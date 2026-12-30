<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Managed Services"></p>

# Showcase: SDK HiTechCloud Managed Services

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Gia hạn, chu kỳ thanh toán và cập nhật trạng thái cho dịch vụ quản trị HiTechCloud.

Tải về: [PowerPoint](hitechcloud-managed-services-sdk-vi.pptx) · [PDF](hitechcloud-managed-services-sdk-vi.pdf)

## Biết mình đang dùng gì và khi nào gia hạn

| Trước đây | Với dự án này |
| --- | --- |
| Danh sách dịch vụ và ngày đến hạn nằm trong bảng tính | servicesByProduct đọc danh sách hiện tại từ API |
| Thông báo bảo trì lẫn trong hộp thư chung | Công cụ của bạn đọc được các cập nhật trạng thái |
| Đoạn mã gọi API chép từ wiki rồi mỗi nơi sửa một kiểu | Mỗi ngôn ngữ có client kèm kiểm thử, sinh từ cùng một manifest |
| Gặp mã 429 là cả script dừng | Client chờ theo Retry-After rồi thử lại, tối đa 3 lần |

## Các lời gọi vòng đời

<img src="images/features-vi.png" alt="Lọc theo sản phẩm; Gia hạn và đổi chu kỳ; Nhãn; Cập nhật trạng thái; Cho cả máy chủ và di động; Sandbox OTE">

## Rà soát hằng tháng

<img src="images/flow-vi.png" alt="Liệt kê dịch vụ → Xem ngày đến hạn → Gắn nhãn → Gia hạn hoặc huỷ">

## Bên trong kho mã

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 11 endpoint |
| Nhóm endpoint: 2 | services, serviceStatus |
| hitechcloud-managed-services-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Cài đặt và gọi lần đầu

1. Tạo token cá nhân tại my.hitechcloud.vn (API & MCP)
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt HITECHCLOUD_TOKEN và HITECHCLOUD_ENV=ote
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/managed-services-sdk
cargo add hitechcloud-managed-services

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-managed-services-sdk
pip install "git+https://$REPO@v0.3.0#subdirectory=python"
go get $REPO/go@v0.3.0

export HITECHCLOUD_TOKEN=hbuat_...
export HITECHCLOUD_ENV=ote   # sandbox, remove for production
```

## Nên biết trước

- **Không vận hành bên trong dịch vụ.** Mở rộng cluster hay chạy truy vấn không thuộc API này
- **Gia hạn và huỷ là thật.** Hãy thử trên OTE trước: trên môi trường thật sẽ tạo hoá đơn hoặc yêu cầu huỷ
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-managed-services-sdk-vi.pdf)
