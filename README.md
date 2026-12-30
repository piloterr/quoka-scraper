<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=quoka-scraper"><img src="images/banner.png" alt="Quoka Scraper API by Piloterr – scrape Quoka data as JSON" width="100%"></a>
</p>

# Quoka Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=quoka-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Quoka Scraper API** lets you extract public data from Quoka as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Quoka Ad API** — Read one Quoka classified ad with its price, location, posting date, description, photos and seller profile.
- **Quoka Search API** — List Quoka classifieds for a keyword or a search URL, with price, location, and the date the card shows.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Quoka Ad API](#quoka-ad-api) | `/v2/quoka/ad` | 100 | Read one Quoka classified ad with its price, location, posting date, description, photos and seller profile. |
| [Quoka Search API](#quoka-search-api) | `/v2/quoka/search` | 100 | List Quoka classifieds for a keyword or a search URL, with price, location, and the date the card shows. |

## Table of contents

- [How it works](#how-it-works)
- [Quoka Ad API](#quoka-ad-api)
- [Quoka Search API](#quoka-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=quoka-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Quoka Ad API

Read one Quoka classified ad with its price, location, posting date, description, photos and seller profile.

`GET | POST https://api.piloterr.com/v2/quoka/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a quoka.de ad page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/quoka/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/wassersport/boote/motorboote/anzeige/motorboot-sloep-schaluppe-konsolenboot-mit-15-ps-motor/74e9d4633d127374ee10f5dd5e63g630.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type QuokaAd = {
  id?: string;
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  images?: string[];
  seller?: {
    url?: string;
    name?: string;
  };
  location?: string;
  posted_at?: string;
  attributes?: unknown[];
  categories?: string[];
  description?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/wassersport/boote/motorboote/anzeige/motorboot-sloep-schaluppe-konsolenboot-mit-15-ps-motor/74e9d4633d127374ee10f5dd5e63g630.html",
});

const response = await fetch(`https://api.piloterr.com/v2/quoka/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as QuokaAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/quoka/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/wassersport/boote/motorboote/anzeige/motorboot-sloep-schaluppe-konsolenboot-mit-15-ps-motor/74e9d4633d127374ee10f5dd5e63g630.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "74e9d4633d127374ee10f5dd5e63g630",
  "url": "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/wassersport/boote/motorboote/anzeige/motorboot-sloep-schaluppe-konsolenboot-mi…",
  "name": "Motorboot Sloep Schaluppe Konsolenboot mit 15 PS Motor",
  "image": "https://s3.quoka.de/quoka/extralarge/20260520/1742/4c86923b061f8c349097a95424cd3789.webp",
  "price": 12999,
  "images": [
    "https://s3.quoka.de/quoka/extralarge/20260520/1742/4c86923b061f8c349097a95424cd3789.webp",
    "https://s3.quoka.de/quoka/top/20260520/1742/c183fc2652e752cf72e8f2cf7adcf871.webp"
  ],
  "seller": {
    "url": "example",
    "name": "example"
  },
  "location": "16515 Oranienburg, Brandenburg",
  "posted_at": "2026-12-28T13:59:00",
  "attributes": [],
  "categories": [
    "Anzeigen",
    "Sport & Wellness"
  ],
  "description": "Hier im Messe Angeboot\nBoot mit 15 PS Motor E-Start\nLänge 485 cm\nBreite 185 cm\nTiefgang 25 cm …",
  "price_display": "12 999 EUR"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad identifier from its URL |
| `url` | string | Canonical ad URL |
| `name` | string | Ad title |
| `image` | string | First photo URL |
| `price` | integer | Numeric price, or null |
| `images` | string[] | Photo URLs |
| `seller` | object | Seller name and profile url, or null |
| `seller.url` | string |  |
| `seller.name` | string |  |
| `location` | string | Postal code, town and region |
| `posted_at` | string | Posting date, or the label the page shows |
| `attributes` | any[] | Listed properties, each with name and value |
| `categories` | string[] | Breadcrumb categories |
| `description` | string | Ad text |
| `price_display` | string | Price label printed on the page |

## Quoka Search API

List Quoka classifieds for a keyword or a search URL, with price, location, and the date the card shows.

`GET | POST https://api.piloterr.com/v2/quoka/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a quoka.de search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/quoka/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "fahrrad",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type QuokaSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    location?: string;
    posted_at?: string;
    description?: string;
    image_count?: number;
    price_display?: string;
    previous_price?: number;
    previous_price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "fahrrad",
});

const response = await fetch(`https://api.piloterr.com/v2/quoka/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as QuokaSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/quoka/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "fahrrad"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "318584524",
      "url": "https://www.quoka.de/anzeigen/auto-motorrad/zubehoer-tuning-sonstiges/fahrrad-dachgepaecktraeger-dachboxen/anzeige/orig-mb-alu-grundtrage…",
      "name": "Orig. MB Alu-Grundträger für GLE, GLC 350",
      "image": "https://s3.quoka.de/quoka/top/20230904/1702/60ef3ee6974c6e0a17404e5a643de6b1.jpg",
      "price": 260,
      "location": "68623 Lampertheim, Hessen",
      "posted_at": "heute 20:13",
      "description": "silberfarben schwarz,abschließbar, Schnellspannbefestigung, Montage ohne Werkzeug (Fahrzeuge ohne Dachreeling), Aerodynamisches,geräuscho…",
      "image_count": 5,
      "price_display": "260.0 EUR",
      "previous_price": 280,
      "previous_price_display": "280.0 EUR"
    },
    {
      "id": "18g8ie7d38ge72i6e3f082d5hgeg456e",
      "url": "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/fahrradzubehoer-teile/anzeige/fahrrad-lenkertasche/18g8ie7d38ge72i6e3f082d5hge…",
      "name": "Fahrrad-Lenkertasche",
      "image": "https://s3.quoka.de/quoka/top/20261203/1436/5ac37672ac2b9d857719fcbb3a0a901c.webp",
      "price": 0,
      "location": "85419 Mauern, Bayern",
      "posted_at": "heute 20:42",
      "description": "Eine Fahrrad-Lenkertasche, auch als Umhängetasche zu nutzen, noch neu und original verpackt, ist zu verschenken. Versand möglich, dann bi…",
      "image_count": 1,
      "price_display": "zu verschenken",
      "previous_price": null,
      "previous_price_display": null
    }
  ],
  "pagination": {
    "next": "https://www.quoka.de/anzeigen?q=fahrrad&pag=2",
    "page": 1,
    "per_page": 21,
    "total_pages": 100,
    "total_results": 3560
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads on the page: id, name, url, price, price_display, previous_price, previous_price_display, location, posted_at, description, image and image_count. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].location` | string |  |
| `results[].posted_at` | string |  |
| `results[].description` | string |  |
| `results[].image_count` | integer |  |
| `results[].price_display` | string |  |
| `results[].previous_price` | integer |  |
| `results[].previous_price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Quoka plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=quoka-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Quoka?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/quoka/ad` **100**, `/v2/quoka/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=quoka-scraper) for plans.

### What data does the Quoka API return?

Each endpoint returns structured JSON: **Quoka Ad** — `id`, `url`, `name`, `image`, `price`, `images`; **Quoka Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=quoka-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=quoka-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=quoka-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=quoka-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Quoka is a trademark of its respective owner. This repository is not affiliated with or endorsed by Quoka. Examples are released under the MIT license.</sub>
