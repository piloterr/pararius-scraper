<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pararius-scraper"><img src="images/banner.png" alt="Pararius Scraper API by Piloterr – scrape Pararius data as JSON" width="100%"></a>
</p>

# Pararius Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pararius-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Pararius Scraper API** lets you extract public data from Pararius as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Pararius Property API** — Get one Pararius rental listing by URL, with rent, postcode, district, interior, status, availability and the full advert text.
- **Pararius Search API** — Search Pararius rentals in the Netherlands by city or search URL: rent, address, surface, rooms, letting agent and links, page by page.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Pararius Property API](#pararius-property-api) | `/v2/pararius/property` | 100 | Get one Pararius rental listing by URL, with rent, postcode, district, interior, status, availability and the full advert text. |
| [Pararius Search API](#pararius-search-api) | `/v2/pararius/search` | 100 | Search Pararius rentals in the Netherlands by city or search URL |

## Table of contents

- [How it works](#how-it-works)
- [Pararius Property API](#pararius-property-api)
- [Pararius Search API](#pararius-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pararius-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Pararius Property API

Get one Pararius rental listing by URL, with rent, postcode, district, interior, status, availability and the full advert text.

`GET | POST https://api.piloterr.com/v2/pararius/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of an apartment, house, studio or room listing on pararius.com, such as a url value returned by Pararius Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/pararius/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.pararius.com/apartment-for-rent/amsterdam/fdb8d5e7/bilderdijkkade",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ParariusProperty = {
  id?: string;
  url?: string;
  city?: string;
  agent?: unknown;
  image?: string;
  price?: number;
  rooms?: number;
  title?: string;
  status?: string;
  address?: string;
  surface?: number;
  interior?: string;
  description?: string;
  postal_code?: string;
  price_display?: string;
  property_type?: string;
  available_from?: string;
};

const params = new URLSearchParams({
  "query": "https://www.pararius.com/apartment-for-rent/amsterdam/fdb8d5e7/bilderdijkkade",
});

const response = await fetch(`https://api.piloterr.com/v2/pararius/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ParariusProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/pararius/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.pararius.com/apartment-for-rent/amsterdam/fdb8d5e7/bilderdijkkade"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "fdb8d5e7",
  "url": "https://www.pararius.com/apartment-for-rent/amsterdam/fdb8d5e7/bilderdijkkade",
  "city": "Amsterdam",
  "agent": null,
  "image": "https://casco-media-prod.global.ssl.fastly.net/listings/api/media/fdb8d5e7-a122-5347-bd29-6c3ad9736f94/207a0d9e-83ab-5f17-8a81-b246d3fb99…",
  "price": 2750,
  "rooms": null,
  "title": "For rent: Flat Bilderdijkkade in Amsterdam",
  "status": "For rent",
  "address": "1053 VA (Da Costabuurt)",
  "surface": null,
  "interior": "Upholstered",
  "description": "A unique, newly completed ground floor flat located in the charming Oud-West neighbourhood, featuring two bedrooms with French doors open…",
  "postal_code": "1053 VA",
  "price_display": "€2,750 pcm",
  "property_type": "apartment",
  "available_from": "Immediately"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Identifier of the listing. |
| `url` | string | URL of the listing. |
| `city` | string | City. |
| `agent` | null | Letting agent, or null. |
| `image` | string | URL of the main photo, or null. |
| `price` | integer | Monthly rent in euros, or null when on request. |
| `rooms` | number | Number of rooms, or null. |
| `title` | string | Title of the listing. |
| `status` | string | Status of the listing, such as For rent. |
| `address` | string | Postcode and district. |
| `surface` | number | Living area in square metres, or null. |
| `interior` | string | Interior level, such as Furnished, Upholstered or Shell. |
| `description` | string | Advert text written by the advertiser. |
| `postal_code` | string | Dutch postcode. |
| `price_display` | string | Rent as written on the page. |
| `property_type` | string | apartment, house, studio or room. |
| `available_from` | string | Availability, such as Immediately, or null. |

## Pararius Search API

Search Pararius rentals in the Netherlands by city or search URL: rent, address, surface, rooms, letting agent and links, page by page.

`GET | POST https://api.piloterr.com/v2/pararius/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A city name, searched among apartments, or a Pararius search URL under /apartments/ or /houses/. |
| `page` | number | — | Result page, starting at 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/pararius/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "amsterdam",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ParariusSearch = {
  results?: {
    id?: string;
    url?: string;
    city?: string;
    agent?: string;
    image?: unknown;
    price?: number;
    rooms?: number;
    title?: string;
    address?: string;
    surface?: number;
    interior?: string;
    price_display?: string;
    property_type?: string;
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
  "query": "amsterdam",
});

const response = await fetch(`https://api.piloterr.com/v2/pararius/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ParariusSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/pararius/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "amsterdam"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "14e66b33",
      "url": "https://www.pararius.com/apartment-for-rent/amsterdam/14e66b33/jacob-van-lennepkade",
      "city": "Amsterdam",
      "agent": "Rotsvast Amsterdam",
      "image": null,
      "price": 2450,
      "rooms": 2,
      "title": "Flat Jacob van Lennepkade",
      "address": "1054 ZW Amsterdam (Overtoomse Sluis)",
      "surface": 65,
      "interior": "Upholstered",
      "price_display": "€2,450 pcm",
      "property_type": "apartment"
    },
    {
      "id": "262db6c1",
      "url": "https://www.pararius.com/apartment-for-rent/amsterdam/262db6c1/ecuplein",
      "city": "Amsterdam",
      "agent": "Prestige Real Estate & Rental",
      "image": null,
      "price": 2500,
      "rooms": 3,
      "title": "Flat Ecuplein 50",
      "address": "1060 RN Amsterdam (De Aker)",
      "surface": 90,
      "interior": "Upholstered",
      "price_display": "€2,500 pcm",
      "property_type": "apartment"
    }
  ],
  "pagination": {
    "next": "https://www.pararius.com/apartments/amsterdam/page-2",
    "page": 1,
    "per_page": 30,
    "total_pages": 31,
    "total_results": 908
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings of the page: id, title, url, price (monthly, in euros), price_display, address, city, image, surface in square metres, rooms, interior, agent and prope |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].city` | string |  |
| `results[].agent` | string |  |
| `results[].image` | null |  |
| `results[].price` | integer |  |
| `results[].rooms` | integer |  |
| `results[].title` | string |  |
| `results[].address` | string |  |
| `results[].surface` | integer |  |
| `results[].interior` | string |  |
| `results[].price_display` | string |  |
| `results[].property_type` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — Pararius plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=pararius-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Pararius?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/pararius/property` **100**, `/v2/pararius/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=pararius-scraper) for plans.

### What data does the Pararius API return?

Each endpoint returns structured JSON: **Pararius Property** — `id`, `url`, `city`, `agent`, `image`, `price`; **Pararius Search** — `results[]`, `results[].id`, `results[].url`, `results[].city`, `results[].agent`, `results[].image`.

### How do I paginate Pararius results?

Use the `page` parameter and keep requesting while the response indicates more results.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=pararius-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pararius-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pararius-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pararius-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Pararius is a trademark of its respective owner. This repository is not affiliated with or endorsed by Pararius. Examples are released under the MIT license.</sub>
