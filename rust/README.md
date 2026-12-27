# hitechcloud-managed-services (Rust)

Official Rust SDK for HiTechCloud Managed Services. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-managed-services = { git = "https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_managed_services::{Client, Options};

# async fn run() -> Result<(), hitechcloud_managed_services::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
