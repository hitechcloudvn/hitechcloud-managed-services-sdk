# frozen_string_literal: true

# Credentials come from HITECHCLOUD_TOKEN.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/managed_services"

client = HiTechCloudManagedServices::Client.new
begin
  puts client.services.service.inspect
rescue HiTechCloudManagedServices::Error => e
  warn "#{e.class}: #{e.message}"
end
