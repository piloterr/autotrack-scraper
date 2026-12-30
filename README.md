<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autotrack-scraper"><img src="images/banner.png" alt="AutoTrack Scraper API by Piloterr – scrape AutoTrack data as JSON" width="100%"></a>
</p>

# AutoTrack Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autotrack-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr AutoTrack Scraper API** lets you extract public data from AutoTrack as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **AutoTrack Ad API** — Read one used-car ad from AutoTrack, Netherlands, by its URL: price in EUR, year, mileage, fuel, colour, photos and description.
- **AutoTrack Search API** — Search used cars on AutoTrack, Netherlands, by make or listing URL: price in EUR, year, mileage, fuel, gearbox, power and town.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [AutoTrack Ad API](#autotrack-ad-api) | `/v2/autotrack/ad` | 100 | Read one used-car ad from AutoTrack, Netherlands, by its URL |
| [AutoTrack Search API](#autotrack-search-api) | `/v2/autotrack/search` | 100 | Search used cars on AutoTrack, Netherlands, by make or listing URL |

## Table of contents

- [How it works](#how-it-works)
- [AutoTrack Ad API](#autotrack-ad-api)
- [AutoTrack Search API](#autotrack-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autotrack-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## AutoTrack Ad API

Read one used-car ad from AutoTrack, Netherlands, by its URL: price in EUR, year, mileage, fuel, colour, photos and description.

`GET | POST https://api.piloterr.com/v2/autotrack/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Ad URL on autotrack.nl (containing /a/ and ending with a long identifier), or its path starting with a slash. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autotrack/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.autotrack.nl/a/volkswagen-polo-1-2-easyline-benzine-blauw-cat_ma74gr100099ge175va3919mt271tr480900-d041bdc1-f5e9-4c14-8c28-a6d96278f9de",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutotrackAd = {
  id?: string;
  url?: string;
  fuel?: string;
  make?: string;
  name?: string;
  year?: number;
  color?: string;
  doors?: number;
  image?: string;
  model?: string;
  price?: number;
  seats?: number;
  images?: string[];
  currency?: string;
  location?: string;
  power_kw?: number;
  body_type?: string;
  mileage_km?: number;
  description?: string;
  transmission?: string;
  power_display?: string;
  price_display?: string;
  mileage_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.autotrack.nl/a/volkswagen-polo-1-2-easyline-benzine-blauw-cat_ma74gr100099ge175va3919mt271tr480900-d041bdc1-f5e9-4c14-8c28-a6d96278f9de",
});

const response = await fetch(`https://api.piloterr.com/v2/autotrack/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutotrackAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autotrack/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.autotrack.nl/a/volkswagen-polo-1-2-easyline-benzine-blauw-cat_ma74gr100099ge175va3919mt271tr480900-d041bdc1-f5e9-4c14-8c28-a6d96278f9de"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "d041bdc1-f5e9-4c14-8c28-a6d96278f9de",
  "url": "https://www.autotrack.nl/a/volkswagen-polo-1-2-easyline-benzine-blauw-cat_ma74gr100099ge175va3919mt271tr480900-d041bdc1-f5e9-4c14-8c28-a6…",
  "fuel": "Benzine",
  "make": "Volkswagen",
  "name": "Volkswagen Polo 1.2 Easyline",
  "year": 2010,
  "color": "Blauw",
  "doors": 5,
  "image": "https://prod.pictures.autoscout24.net/listing-images/d041bdc1-f5e9-4c14-8c28-a6d96278f9de_870b0b84-1b2c-40a4-9044-8be8ab9d2bee.jpg/1280x9…",
  "model": "Polo",
  "price": 3449,
  "seats": 5,
  "images": [
    "https://prod.pictures.autoscout24.net/listing-images/d041bdc1-f5e9-4c14-8c28-a6d96278f9de_870b0b84-1b2c-40a4-9044-8be8ab9d2bee.jpg/1280x9…",
    "https://prod.pictures.autoscout24.net/listing-images/d041bdc1-f5e9-4c14-8c28-a6d96278f9de_03ebf151-596b-4e2e-9fda-b25631954c9c.jpg/1280x9…"
  ],
  "currency": "EUR",
  "location": "BARNEVELD",
  "power_kw": 44,
  "body_type": "Hatchback",
  "mileage_km": 183136,
  "description": "Het is een van de kernwaarden van het merk Volkswagen: veiligheid. Achter het stuur van een Volkswagen heeft u altijd de controle, u bent…",
  "transmission": "Handgeschakeld",
  "power_display": "44 kW (60 PK)",
  "price_display": "€ 3.449",
  "mileage_display": "183.136 km"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | AutoTrack ad identifier. |
| `url` | string | Address of the ad. |
| `fuel` | string | Fuel type, in Dutch. |
| `make` | string | Car make. |
| `name` | string | Title of the ad. |
| `year` | integer | Year of first registration or model year. |
| `color` | string | Exterior colour, in Dutch. |
| `doors` | integer | Number of doors. |
| `image` | string | URL of the first photo. |
| `model` | string | Car model. |
| `price` | integer | Asking price in euros. |
| `seats` | integer | Number of seats. |
| `images` | string[] | URLs of the photos of the car. |
| `currency` | string | Currency of the price: EUR. |
| `location` | string | Town of the seller. |
| `power_kw` | integer | Engine power in kilowatts. |
| `body_type` | string | Body style, such as Hatchback. |
| `mileage_km` | integer | Distance on the odometer, in kilometres. |
| `description` | string | Seller's text about the car, as plain text. |
| `transmission` | string | Gearbox type, in Dutch. |
| `power_display` | string | Engine power in kW and PK (horsepower). |
| `price_display` | string | Price formatted in Dutch style, such as € 3.449. |
| `mileage_display` | string | Mileage as written on the site, such as 183.136 km. |

## AutoTrack Search API

Search used cars on AutoTrack, Netherlands, by make or listing URL: price in EUR, year, mileage, fuel, gearbox, power and town.

`GET | POST https://api.piloterr.com/v2/autotrack/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A make name, such as volvo or volkswagen, or an autotrack.nl listing URL (not an ad URL). |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autotrack/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "volvo",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutotrackSearch = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    make?: string;
    name?: string;
    year?: number;
    image?: string;
    model?: string;
    price?: number;
    currency?: string;
    location?: string;
    power_kw?: number;
    mileage_km?: number;
    transmission?: string;
    power_display?: string;
    price_display?: string;
    mileage_display?: string;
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
  "query": "volvo",
});

const response = await fetch(`https://api.piloterr.com/v2/autotrack/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutotrackSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autotrack/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "volvo"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "60658433",
      "url": "https://www.autotrack.nl/a/volvo-xc60-diesel-2017-60658433",
      "fuel": "Diesel",
      "make": "Volvo",
      "name": "Volvo XC60 AWD 2.4D D5 motor 191pk Summum Polar+ 2000kg trek Top staat",
      "year": 2017,
      "image": "https://cdn.autotrack.nl/60658433/0-d4e0434d7a97d68002ebdb360931d224.jpg?h=325&w=433",
      "model": "XC60",
      "price": 18950,
      "currency": "EUR",
      "location": "Hollandscheveld",
      "power_kw": 140,
      "mileage_km": 138829,
      "transmission": "Automaat",
      "power_display": "140 kW (191 PK)",
      "price_display": "€ 18.950",
      "mileage_display": "138.829 km"
    },
    {
      "id": "60649579",
      "url": "https://www.autotrack.nl/a/volvo-xc60-benzine-2017-60649579",
      "fuel": "Benzine",
      "make": "Volvo",
      "name": "Volvo XC60 2.0 T5 245pk FWD Polar+ Panodak, Camera, Leer, StoelVerw, Haak 1600kg",
      "year": 2017,
      "image": "https://cdn.autotrack.nl/60649579/0-21c895b40538293fb3ddf4efc01bbb15.jpg?h=325&w=433",
      "model": "XC60",
      "price": 23449,
      "currency": "EUR",
      "location": "Wijchen",
      "power_kw": 180,
      "mileage_km": 122018,
      "transmission": "Automaat",
      "power_display": "180 kW (245 PK)",
      "price_display": "€ 23.449",
      "mileage_display": "122.018 km"
    }
  ],
  "pagination": {
    "next": "https://www.autotrack.nl/aanbod?data.merkModel.filter.0.slug=volvo&pageNumber=2&pageSize=30&sortField=relevance&sortOrder=asc",
    "page": 1,
    "per_page": 30,
    "total_pages": 348,
    "total_results": 10412
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Cars on this page: id, name, url, price, price_display, currency (EUR), location, make, model, year, mileage_km, mileage_display, fuel, transmission, power_kw,  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].make` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].model` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].power_kw` | integer |  |
| `results[].mileage_km` | integer |  |
| `results[].transmission` | string |  |
| `results[].power_display` | string |  |
| `results[].price_display` | string |  |
| `results[].mileage_display` | string |  |
| `pagination` | object | page, per_page (cars on this page), total_results, total_pages and next (URL of the following page, or null). |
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
- **One API key, hundreds of sources** — AutoTrack plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autotrack-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape AutoTrack?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/autotrack/ad` **100**, `/v2/autotrack/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=autotrack-scraper) for plans.

### What data does the AutoTrack API return?

Each endpoint returns structured JSON: **AutoTrack Ad** — `id`, `url`, `fuel`, `make`, `name`, `year`; **AutoTrack Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].make`, `results[].name`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autotrack-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autotrack-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autotrack-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autotrack-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>AutoTrack is a trademark of its respective owner. This repository is not affiliated with or endorsed by AutoTrack. Examples are released under the MIT license.</sub>
