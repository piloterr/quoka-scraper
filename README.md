<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Quoka Scraper API by Piloterr – scrape Quoka data as JSON" width="100%"></a>
</p>

# Quoka Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Quoka Scraper API** lets you extract public data from Quoka as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Quoka Ad API** — Read one Quoka ad, including its price, location, date, description, images, and seller.
- **Quoka Search API** — List Quoka classifieds for a keyword or a search URL, with price, location, and the date the card shows.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Quoka Ad API](#quoka-ad-api) | `/v2/quoka/ad` | 100 | Read one Quoka ad, including its price, location, date, description, images, and seller. |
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

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Quoka Ad API

Read one Quoka ad, including its price, location, date, description, images, and seller.

`GET | POST https://api.piloterr.com/v2/quoka/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Quoka ad URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/quoka/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/fahrraeder/mountain-bikes-bmx-raeder-rennraeder/anzeige/gravelbike-scott/49fh7h091d547i8317d7g11i3e702dd2.html",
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
  attributes?: {
    name?: string;
    value?: string;
  }[];
  categories?: string[];
  description?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/fahrraeder/mountain-bikes-bmx-raeder-rennraeder/anzeige/gravelbike-scott/49fh7h091d547i8317d7g11i3e702dd2.html",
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

{"query": "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/fahrraeder/mountain-bikes-bmx-raeder-rennraeder/anzeige/gravelbike-scott/49fh7h091d547i8317d7g11i3e702dd2.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "49fh7h091d547i8317d7g11i3e702dd2",
  "url": "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/fahrraeder/mountain-bikes-bmx-raeder-rennraeder/anzeige/gravelbike-scott/49fh7…",
  "name": "Gravelbike Scott",
  "image": "https://s3.quoka.de/quoka/extralarge/20261212/2206/dbd7e2e2eee5268b989316304c9a6a13.webp",
  "price": 2200,
  "images": [
    "https://s3.quoka.de/quoka/extralarge/20261212/2206/dbd7e2e2eee5268b989316304c9a6a13.webp",
    "https://s3.quoka.de/quoka/top/20261212/2206/39e68820fc8a45b9b3e8d33bab2c4e37.webp"
  ],
  "seller": {
    "url": "example",
    "name": "example"
  },
  "location": "67059 Ludwigshafen, Rheinland-Pfalz",
  "posted_at": "2026-12-13T11:08:00",
  "attributes": [
    {
      "name": "Übergabe",
      "value": "Abholung"
    }
  ],
  "categories": [
    "Anzeigen",
    "Sport & Wellness"
  ],
  "description": "ich biete hier mein Scott Addict Gravel in Größe S zum Verkauf an.\nDas Fahrrad wurde im Winter 2025 gekauft. Hat maximal vier Ausfahrten …",
  "price_display": "2 200 EUR"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `images` | string[] |  |
| `seller` | object |  |
| `seller.url` | string |  |
| `seller.name` | string |  |
| `location` | string |  |
| `posted_at` | string |  |
| `attributes[]` | object[] |  |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `categories` | string[] |  |
| `description` | string |  |
| `price_display` | string |  |

## Quoka Search API

List Quoka classifieds for a keyword or a search URL, with price, location, and the date the card shows.

`GET | POST https://api.piloterr.com/v2/quoka/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Quoka search URL. |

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
    previous_price?: unknown;
    previous_price_display?: unknown;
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
      "id": "282956913",
      "url": "https://www.quoka.de/anzeigen/auto-motorrad/zubehoer-tuning-sonstiges/fahrrad-dachgepaecktraeger-dachboxen/dachgepaecktraeger/anzeige/2-e…",
      "name": "2-er Set Dachgepäckträger AUTOMAXI (Regenrinne)",
      "image": "https://s3.quoka.de/quoka/top/20230807/0838/490aac876ec8f702abc92f0e4f636935.jpg",
      "price": 50,
      "location": "63526 Erlensee, Hessen",
      "posted_at": "heute 11:26",
      "description": "2-er Set Dachgepäckträger AUTOMAXI (Regenrinne) schwarz, sehr stabil, stufenlos verstellbar bis 148 cm Breite; gebraucht, guter Zustand",
      "image_count": 3,
      "price_display": "50 EUR",
      "previous_price": null,
      "previous_price_display": null
    }
  ],
  "pagination": {
    "next": "https://www.quoka.de/anzeigen?q=fahrrad&pag=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 186,
    "total_results": 3703
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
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
| `results[].previous_price` | null |  |
| `results[].previous_price_display` | null |  |
| `pagination` | object |  |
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
- **One API key, hundreds of sources** — Quoka plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Quoka?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/quoka/ad` **100**, `/v2/quoka/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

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

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Quoka is a trademark of its respective owner. This repository is not affiliated with or endorsed by Quoka. Examples are released under the MIT license.</sub>
