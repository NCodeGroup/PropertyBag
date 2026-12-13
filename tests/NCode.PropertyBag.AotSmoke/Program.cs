// Copyright © NCode Group
// SPDX-License-Identifier: Apache-2.0

using Microsoft.Extensions.DependencyInjection;
using NCode.PropertyBag;

const string initialUserName = "alice";
const string scopedUserName = "bob";
const int initialRetryCount = 3;
const int childRetryCount = 5;
const int workerCount = 100;

PropertyBagKey<string> userNameKey = new("UserName");
PropertyBagKey<int> retryCountKey = new("RetryCount");
PropertyBagKey<DateTime> stampKey = new("Stamp");

ServiceCollection services = new();
services.AddPropertyBag();
using ServiceProvider provider = services.BuildServiceProvider();

IPropertyBagFactory factory = provider.GetRequiredService<IPropertyBagFactory>();
IPropertyBag bag = factory.Create();
bag.SetValue(userNameKey, initialUserName)
    .SetValue(retryCountKey, initialRetryCount)
    .SetValue(stampKey, DateTime.UnixEpoch);

string? inside;
bool foundInside;
using (bag.Scope(userNameKey, scopedUserName))
{
    foundInside = bag.TryGetValue(userNameKey, out inside);
}

Check(foundInside && inside == scopedUserName, "scope overrides a value");

bool foundAfter = bag.TryGetValue(userNameKey, out string? after);
Check(foundAfter && after == initialUserName, "scope restores a value");

bool foundRetries = bag.TryGetValue(retryCountKey, out int retries);
Check(foundRetries && retries == initialRetryCount, "value types round-trip");

IReadOnlyPropertyBag readOnly = bag.AsReadOnly();
IPropertyBag child = readOnly.CreateChild();
child.SetValue(retryCountKey, childRetryCount);
int childRetries = child.GetValue(retryCountKey);
string? childUserName = child.GetValue(userNameKey);
Check(childRetries == childRetryCount, "a layered bag overrides its parent");
Check(childUserName == initialUserName, "a layered bag reads through to its parent");

ConcurrentPropertyBagDictionary shared = new();
Parallel.For(0, workerCount, index =>
{
    PropertyBagKey<int> workerKey = new($"Worker{index}");
    shared.SetValue(workerKey, index);
});
IReadOnlyDictionary<PropertyBagKey, object?> entries = shared;
Check(entries.Count == workerCount, "a concurrent bag holds every write");

IPropertyBag clone = bag.Clone();
clone.Remove(userNameKey);
bool bagHasUserName = bag.ContainsKey(userNameKey);
bool cloneHasUserName = clone.ContainsKey(userNameKey);
Check(bagHasUserName && !cloneHasUserName, "a clone is independent");

Console.WriteLine("NCode.PropertyBag AOT smoke test passed.");
return 0;

static void Check(bool condition, string description)
{
    if (condition)
        return;

    Console.Error.WriteLine($"AOT smoke test failed: {description}.");
    Environment.Exit(1);
}
