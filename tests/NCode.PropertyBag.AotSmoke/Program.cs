// Copyright © NCode Group
// SPDX-License-Identifier: Apache-2.0

using Microsoft.Extensions.DependencyInjection;
using NCode.PropertyBag;

PropertyBagKey<string> userNameKey = new("UserName");
PropertyBagKey<int> retryCountKey = new("RetryCount");
PropertyBagKey<DateTime> stampKey = new("Stamp");

ServiceCollection services = new();
services.AddPropertyBag();
using ServiceProvider provider = services.BuildServiceProvider();

IPropertyBag bag = provider.GetRequiredService<IPropertyBagFactory>().Create();
bag.SetValue(userNameKey, "alice")
    .SetValue(retryCountKey, 3)
    .SetValue(stampKey, DateTime.UnixEpoch);

using (bag.Scope(userNameKey, "bob"))
{
    Check(
        bag.TryGetValue(userNameKey, out string? inside) && inside == "bob",
        "scope overrides a value"
    );
}

Check(
    bag.TryGetValue(userNameKey, out string? after) && after == "alice",
    "scope restores a value"
);
Check(bag.TryGetValue(retryCountKey, out int retries) && retries == 3, "value types round-trip");

IReadOnlyPropertyBag readOnly = bag.AsReadOnly();
IPropertyBag child = readOnly.CreateChild().SetValue(retryCountKey, 5);
Check(child.GetValue(retryCountKey) == 5, "a layered bag overrides its parent");
Check(child.GetValue(userNameKey) == "alice", "a layered bag reads through to its parent");

ConcurrentPropertyBagDictionary shared = new();
Parallel.For(0, 100, index => shared.SetValue(new PropertyBagKey<int>($"Worker{index}"), index));
Check(
    ((IReadOnlyDictionary<PropertyBagKey, object?>)shared).Count == 100,
    "a concurrent bag holds every write"
);

IPropertyBag clone = bag.Clone();
clone.Remove(userNameKey);
Check(bag.ContainsKey(userNameKey) && !clone.ContainsKey(userNameKey), "a clone is independent");

Console.WriteLine("NCode.PropertyBag AOT smoke test passed.");
return 0;

static void Check(bool condition, string description)
{
    if (condition)
        return;

    Console.Error.WriteLine($"AOT smoke test failed: {description}.");
    Environment.Exit(1);
}
