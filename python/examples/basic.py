"""Example: credentials come from HITECHCLOUD_TOKEN."""

from hitechcloud_managed_services import ApiError, ManagedServices


def main() -> None:
    client = ManagedServices()
    try:
        print(client.services.service())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
