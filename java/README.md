# HiTechCloud Managed Services — Java SDK

Maven coordinates: `vn.hitechcloud:hitechcloud-managed-services:0.3.0` (Java 17+).

```java
ManagedServicesClient client = ClientOptions.builder()
    .apiKey(System.getenv("HITECHCLOUD_TOKEN"))
    .build();
```

Build and test: `mvn -B test`. See the repository [README](../README.md) for the full guide.
