# HiTechCloud Managed Services — .NET SDK

NuGet package: `HiTechCloud.ManagedServices` (.NET 8).

```csharp
using HiTechCloud.ManagedServices;

var client = new ManagedServicesClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_TOKEN") });
```

Build and test: `dotnet test tests/HiTechCloud.ManagedServices.Tests`. See the repository [README](../README.md) for the full guide.
