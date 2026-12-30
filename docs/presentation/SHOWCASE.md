<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Managed Services SDK"></p>

# HiTechCloud Managed Services SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Renewals, billing cycles and status updates for managed HiTechCloud services.

Download: [PowerPoint](hitechcloud-managed-services-sdk-en.pptx) · [PDF](hitechcloud-managed-services-sdk-en.pdf)

## Know what you run and when it renews

| Before | With this project |
| --- | --- |
| The list of services and due dates lives in a spreadsheet | servicesByProduct reads the current list from the API |
| Maintenance notices are lost in a shared mailbox | Status updates can be read by your own tooling |
| Request code is copied from a wiki page and slowly diverges | A tested client per language, all generated from the same manifest |
| A 429 answer stops the whole script | The client waits for Retry-After and tries again, up to 3 times |

## The lifecycle calls

<img src="images/features-en.png" alt="Filter by product; Renew and change cycle; Labels; Status updates; Server and mobile languages; OTE sandbox">

## A monthly review

<img src="images/flow-en.png" alt="List services → Check dates → Label → Renew or cancel">

## Inside this repository

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 11 endpoints |
| Endpoint groups: 2 | services, serviceStatus |
| hitechcloud-managed-services-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## Set up and make the first call

1. Create a personal access token at my.hitechcloud.vn (API & MCP)
2. Install the package for your language, see the Install table
3. Set HITECHCLOUD_TOKEN and HITECHCLOUD_ENV=ote
4. Run the example in the examples folder of your language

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

## Know this first

- **No operations inside the service.** Scaling a cluster or running a query is not part of this API
- **Renew and cancel are real.** Try both on OTE first: production calls create invoices or cancellations
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-managed-services-sdk-en.pdf)
