<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Managed Services: Gia hạn, chu kỳ thanh toán và cập nhật trạng thái cho dịch vụ quản trị HiTechCloud"></p>

# SDK HiTechCloud Managed Services

[English](README.md) · **Tiếng Việt**

Bộ thư viện cho các dịch vụ HiTechCloud chưa có API vận hành riêng: Kubernetes, container registry, cơ sở dữ liệu, bảo mật, giám sát và dịch vụ AI. Dành cho khách theo dõi nhiều hợp đồng. SDK lo vòng đời dịch vụ, không can thiệp vào bên trong dịch vụ. Bạn cần token my.hitechcloud.vn.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-managed-services-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-managed-services-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Các lời gọi vòng đời: Lọc theo sản phẩm; Gia hạn và đổi chu kỳ; Nhãn; Cập nhật trạng thái; Cho cả máy chủ và di động; Sandbox OTE"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Liệt kê dịch vụ → Xem ngày đến hạn → Gắn nhãn → Gia hạn hoặc huỷ"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | Bearer token: token cá nhân `hbuat_…`, hoặc JWT |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/ai-platform](https://hitechcloud.vn/ai-platform), [/blockchain-node](https://hitechcloud.vn/blockchain-node), [/cyber-security-maturity-program-vcsmp](https://hitechcloud.vn/cyber-security-maturity-program-vcsmp), [/hitechcloud-threat-hunting](https://hitechcloud.vn/hitechcloud-threat-hunting), [/hitechcloud-vcwaf-cloud-firewall](https://hitechcloud.vn/hitechcloud-vcwaf-cloud-firewall), [/hitechcloud-vmonitor-platform](https://hitechcloud.vn/hitechcloud-vmonitor-platform), [/hitechcloud-vwaf](https://hitechcloud.vn/hitechcloud-vwaf), [/soc-threat-intelligence](https://hitechcloud.vn/soc-threat-intelligence), [/synthetic-monitoring](https://hitechcloud.vn/synthetic-monitoring), [/vdb-mysql](https://hitechcloud.vn/vdb-mysql), [/vks-kubernetes](https://hitechcloud.vn/vks-kubernetes) |
| Package Laravel | [hitechcloudvn/hitechcloud-managed-services-laravel](https://github.com/hitechcloudvn/hitechcloud-managed-services-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk/releases/download/v0.3.0/hitechcloud-managed-services-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-managed-services @ git+https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-managed-services-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/managed-services-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/managed-services-sdk)) |
| Java 17+ | tải `hitechcloud-managed-services-0.3.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-managed-services:0.3.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.ManagedServices.0.3.0.nupkg` trong release (`dotnet add package HiTechCloud.ManagedServices` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-managed-services", git: "https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-managed-services` ([crates.io](https://crates.io/crates/hitechcloud-managed-services)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-managed-services-kotlin:0.3.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk.git", from: "0.3.0")`, product `HiTechCloudManagedServices` |
| Dart 3.3+ / Flutter | `hitechcloud_managed_services: {git: {url: https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_managed_services` khi đã lên pub.dev) |

## Bắt đầu nhanh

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

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: token cá nhân `hbuat_…`, hoặc JWT |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Tạo token cá nhân tại my.hitechcloud.vn (API & MCP). Nếu cần đăng nhập bằng email, mật khẩu và 2FA, có tự làm mới token, hãy dùng [SDK User API](https://github.com/hitechcloudvn/hitechcloud-sdk).

## Sandbox OTE

`ote` (https://ote.hitechcloud.vn/api) là môi trường thử nghiệm (Operational Test Environment) của User API. Đăng nhập bằng tài khoản hoặc token my.hitechcloud.vn của chính bạn: các endpoint đọc trả dữ liệu thật, chỉ đọc; mọi thao tác ghi (đặt hàng, thanh toán, gia hạn, huỷ, DNS, hạ tầng) được mô phỏng trong sandbox riêng với id 700000000–799999999 và không bao giờ chạm vào tài khoản thật. Đặt lại sandbox bằng `POST /ote/reset`, xem trạng thái bằng `GET /ote/state` (tức `https://ote.hitechcloud.vn/api/ote/reset` và `/ote/state`); phản hồi có header `X-HiTechCloud-Environment: ote`. Tài liệu: <https://ote.hitechcloud.vn/docs>.

Chọn bằng `HITECHCLOUD_ENV=ote` (hoặc `HITECHCLOUD_API_URL=ote`), hoặc trong code:

| Ngôn ngữ | Tuỳ chọn |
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

## Sản phẩm

Lọc dịch vụ theo sản phẩm bằng `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) hoặc `servicesByProduct(key)` (Kotlin, Swift, Dart); hàm gọi `GET /service` và giữ các dịch vụ có `category_url` thuộc sản phẩm.

| Khoá | Sản phẩm | Danh mục trên cổng |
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

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `services` | GET | `/service` | Liệt kê dịch vụ |
| `services` | GET | `/service/{id}` | Chi tiết dịch vụ |
| `services` | GET | `/service/{id}/methods` | Liệt kê thao tác mà dịch vụ hỗ trợ |
| `services` | POST | `/service/{id}/cancel` | Huỷ dịch vụ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Nhãn dịch vụ |
| `services` | POST | `/service/{id}/label` | Đổi nhãn dịch vụ |
| `services` | POST | `/service/{id}/renew` | Gia hạn dịch vụ thủ công **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/cycle` | Liệt kê chu kỳ thanh toán |
| `services` | POST | `/service/{id}/cycle` | Đổi chu kỳ thanh toán |
| `serviceStatus` | GET | `/statuses` | Liệt kê cập nhật theo trạng thái |
| `serviceStatus` | PUT | `/statuses/{id}` | Chi tiết một cập nhật trạng thái |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error": ["<code>"]}`.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
