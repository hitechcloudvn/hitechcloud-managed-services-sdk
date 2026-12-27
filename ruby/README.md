# hitechcloud-managed-services (Ruby)

Official Ruby SDK for HiTechCloud Managed Services. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-managed-services", git: "https://github.com/hitechcloudvn/hitechcloud-managed-services-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/managed_services"

client = HiTechCloudManagedServices::Client.new # reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
```

Errors inherit from `HiTechCloudManagedServices::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
