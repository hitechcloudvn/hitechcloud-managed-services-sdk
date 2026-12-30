<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Managed Services SDK: Renewals, billing cycles and status updates for managed HiTechCloud services"></p>

# HiTechCloud Managed Services SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for HiTechCloud services that do not have their own operations API yet: Kubernetes, container registry, databases, security, monitoring and AI services. For customers who track many contracts. The SDK covers the service lifecycle, not the inside of the service. You need a my.hitechcloud.vn token.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-managed-services-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-managed-services-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="The lifecycle calls: Filter by product; Renew and change cycle; Labels; Status updates; Server and mobile languages; OTE sandbox"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="List services → Check dates → Label → Renew or cancel"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://api.hitechcloud.vn/api` |
| Authentication | Bearer token: personal access token `hbuat_…`, or a JWT |
| Portal (keys, settings) | <https://my.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/user-api> |
| Products | [/ai-platform](https://hitechcloud.vn/ai-platform), [/blockchain-node](https://hitechcloud.vn/blockchain-node), [/cyber-security-maturity-program-vcsmp](https://hitechcloud.vn/cyber-security-maturity-program-vcsmp), [/hitechcloud-threat-hunting](https://hitechcloud.vn/hitechcloud-threat-hunting), [/hitechcloud-vcwaf-cloud-firewall](https://hitechcloud.vn/hitechcloud-vcwaf-cloud-firewall), [/hitechcloud-vmonitor-platform](https://hitechcloud.vn/hitechcloud-vmonitor-platform), [/hitechcloud-vwaf](https://hitechcloud.vn/hitechcloud-vwaf), [/soc-threat-intelligence](https://hitechcloud.vn/soc-threat-intelligence), [/synthetic-monitoring](https://hitechcloud.vn/synthetic-monitoring), [/vdb-mysql](https://hitechcloud.vn/vdb-mysql), [/vks-kubernetes](https://hitechcloud.vn/vks-kubernetes) |
| Laravel package | [hitechcloudvn/hitechcloud-managed-services-laravel](https://github.com/hitechcloudvn/hitechcloud-managed-services-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk/releases/download/v0.3.0/hitechcloud-managed-services-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-managed-services @ git+https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-managed-services-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/managed-services-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/managed-services-sdk)) |
| Java 17+ | download `hitechcloud-managed-services-0.3.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-managed-services:0.3.0` once published) |
| C# / .NET 8 | download `HiTechCloud.ManagedServices.0.3.0.nupkg` from the release (`dotnet add package HiTechCloud.ManagedServices` once published) |
| Ruby 3.1+ | `gem "hitechcloud-managed-services", git: "https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-managed-services` ([crates.io](https://crates.io/crates/hitechcloud-managed-services)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-managed-services-kotlin:0.3.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk.git", from: "0.3.0")`, product `HiTechCloudManagedServices` |
| Dart 3.3+ / Flutter | `hitechcloud_managed_services: {git: {url: https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_managed_services` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { ManagedServices } from "hitechcloud-managed-services";

const client = new ManagedServices({ apiKey: process.env.HITECHCLOUD_TOKEN });
const result = await client.services.service();
```

**Python**

```python
from hitechcloud_managed_services import ManagedServices

client = ManagedServices()  # reads HITECHCLOUD_* from the environment
result = client.services.service()
```

**Go**

```go
client, err := managedservices.NewClient(managedservices.Options{}) // reads HITECHCLOUD_*
result, err := client.Services.Service(ctx)
```

**Kotlin**

```kotlin
val client = ManagedServices() // reads HITECHCLOUD_*
val result = client.services.service() // suspend
```

**Swift**

```swift
let client = try ManagedServices() // reads HITECHCLOUD_*
let result = try await client.services.service()
```

**Dart / Flutter**

```dart
final client = ManagedServices(); // reads HITECHCLOUD_*
final result = await client.services.service();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_API_URL` | Base URL or preset name (default `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset used when no base URL is set: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: personal access token `hbuat_…`, or a JWT |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create a personal access token at my.hitechcloud.vn (API & MCP). To sign in with email, password and 2FA, with automatic refresh, use the [User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk).

## OTE sandbox

`ote` (https://ote.hitechcloud.vn/api) is the Operational Test Environment of the User API. Sign in with your own my.hitechcloud.vn credentials or token: read endpoints return your real data, read-only; every write (orders, payments, renewals, cancellations, DNS and infrastructure actions) is simulated in a private sandbox with ids 700000000–799999999 and never touches your real account. Reset the sandbox with `POST /ote/reset` and inspect it with `GET /ote/state` (that is `https://ote.hitechcloud.vn/api/ote/reset` and `/ote/state`); responses carry `X-HiTechCloud-Environment: ote`. Reference: <https://ote.hitechcloud.vn/docs>.

Select it with `HITECHCLOUD_ENV=ote` (or `HITECHCLOUD_API_URL=ote`), or in code:

| Language | Option |
|---|---|
| TypeScript | `new ManagedServices({ baseUrl: "ote" })` |
| Python | `ManagedServices(base_url="ote")` |
| Go | `managedservices.NewClient(managedservices.Options{BaseURL: "ote"})` |
| PHP | `new ManagedServicesClient(['baseUrl' => 'ote'])` |
| Java | `ClientOptions.builder().baseUrl("ote").build()` |
| C# | `new ManagedServicesClient(new ClientOptions { BaseUrl = "ote" })` |
| Ruby | `HiTechCloudManagedServices::Client.new(base_url: "ote")` |
| Rust | `Options { base_url: Some("ote".into()), ..Default::default() }` |
| Kotlin | `ManagedServices(ClientOptions(baseUrl = "ote"))` |
| Swift | `ManagedServices(options: ClientOptions(baseURL: "ote"))` |
| Dart | `ManagedServices(ClientOptions(baseUrl: 'ote'))` |

## Products

Filter your services by product with `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) or `servicesByProduct(key)` (Kotlin, Swift, Dart); the helpers call `GET /service` and keep the services whose `category_url` belongs to the product.

| Key | Product | Portal categories |
|---|---|---|
| `kubernetes` | [vKS / vMKS Kubernetes](https://hitechcloud.vn/vks-kubernetes) | `126-kubernetes-` |
| `managed-database` | [Managed Database (vDB)](https://hitechcloud.vn/vdb-mysql) | `database-as-a-service`, `kafka`, `vdb-opensearch`, `hitechcloud-caching-service--vcas-`, `mariadb`, `mysql`, `postgresql`, `redis`, `hitechcloud-queue-service-vkqs`, `managed-database` |
| `cloud-firewall` | [vCWAF Cloud Firewall](https://hitechcloud.vn/hitechcloud-vcwaf-cloud-firewall) | `cloud-firewall`, `vcwaf` |
| `vwaf` | [HiTechCloud vWAF](https://hitechcloud.vn/hitechcloud-vwaf) | `hitechcloud-waf` |
| `anti-ddos` | [HiTechCloud Anti-DDoS](https://hitechcloud.vn/hitechcloud-vwaf) | `hitechcloud-anti-ddos` |
| `vcsmp` | [vCSMP](https://hitechcloud.vn/cyber-security-maturity-program-vcsmp) | `hitechcloud-vcsmp` |
| `vsoc` | [Virtual SOC](https://hitechcloud.vn/soc-threat-intelligence) | `virtual-soc--vsoc-` |
| `endpoint-security` | [Endpoint Security](https://hitechcloud.vn/hitechcloud-threat-hunting) | `endpoint-security`, `vcloudrity` |
| `vmonitor` | [vMonitor Platform](https://hitechcloud.vn/hitechcloud-vmonitor-platform) | `vmonitor-platform`, `vmonitor-platform-metric-`, `vmonitor-platform-log` |
| `synthetic-monitoring` | [Synthetic Monitoring](https://hitechcloud.vn/synthetic-monitoring) | `synthetic-monitoring` |
| `ai-gateway` | [AI Gateway](https://hitechcloud.vn/ai-platform) | `ai-gateway` |
| `blockchain-node` | [Blockchain Node](https://hitechcloud.vn/blockchain-node) | `blockchain-node` |

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `serviceStatus` | GET | `/statuses` | List status updates by status |
| `serviceStatus` | PUT | `/statuses/{id}` | Details of a status update |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error": ["<code>"]}`.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
