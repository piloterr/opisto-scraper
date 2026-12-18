<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Opisto Scraper API by Piloterr – scrape Opisto data as JSON" width="100%"></a>
</p>

# Opisto Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Opisto Scraper API** lets you extract public data from Opisto as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Opisto Product API** — Extract one Opisto used part from its URL or id.
- **Opisto Search API** — Search Opisto used auto parts by keyword or search URL.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Opisto Product API](#opisto-product-api) | `/v2/opisto/product` | 100 | Extract one Opisto used part from its URL or id. Omitting region opens the French page. Pass es or it to open the same id on Spain or Italy. |
| [Opisto Search API](#opisto-search-api) | `/v2/opisto/search` | 100 | Search Opisto used auto parts by keyword or search URL. Omitting region uses the French storefront. Pass es or it for Spain or Italy. |

## Table of contents

- [How it works](#how-it-works)
- [Opisto Product API](#opisto-product-api)
- [Opisto Search API](#opisto-search-api)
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

## Opisto Product API

Extract one Opisto used part from its URL or id. Omitting region opens the French page. Pass es or it to open the same id on Spain or Italy.

`GET | POST https://api.piloterr.com/v2/opisto/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Product URL or a numeric Opisto id. A search URL returns `400`. A bare id uses `region` (default `fr`). |
| `region` | string | — | Storefront when `query` is a bare id: `fr` (default), `es` or `it`. Ignored when `query` is a URL. Any other value returns `400`. |
| `return_page_source` | boolean | — | When `true`, returns `{ "result": "<html>" }` instead of the parsed JSON. Default `false`. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/opisto/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.opisto.com/es/auto/ficha-del-producto/132838597/alternador-mercedes-benz-clase-c",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type OpistoProduct = {
  id?: string;
  url?: string;
  sold?: boolean;
  brand?: string;
  image?: string;
  price?: number;
  title?: string;
  images?: string[];
  seller?: {
    id?: string;
    name?: string;
    rating?: number;
    review_count?: number;
  };
  premium?: boolean;
  vehicle?: {
    vin?: string;
    fuel?: string;
    brand?: string;
    color?: string;
    doors?: number;
    model?: string;
    range?: string;
    finish?: string;
    gearbox?: string;
    mileage?: unknown;
    engine_cc?: number;
    color_code?: unknown;
    engine_code?: string;
    horse_power?: number;
    gearbox_code?: string;
    first_registration?: unknown;
  };
  category?: string;
  currency?: string;
  in_stock?: boolean;
  quantity?: number;
  condition?: number;
  description?: string;
  price_ex_vat?: number;
  shipping_cost?: number;
  warranty_months?: number;
  compare_at_price?: unknown;
  manufacturer_price?: unknown;
  discount_percentage?: unknown;
  shipping_delay_days?: number;
  manufacturer_reference?: string;
};

const params = new URLSearchParams({
  "query": "https://www.opisto.com/es/auto/ficha-del-producto/132838597/alternador-mercedes-benz-clase-c",
});

const response = await fetch(`https://api.piloterr.com/v2/opisto/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as OpistoProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/opisto/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.opisto.com/es/auto/ficha-del-producto/132838597/alternador-mercedes-benz-clase-c"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "132838597",
  "url": "https://www.opisto.com/es/auto/ficha-del-producto/132838597/alternador-mercedes-benz-clase-c",
  "sold": false,
  "brand": "MERCEDES",
  "image": "https://opisto-prod-pic.opisto.s3.eu-west-1.bso.st/6360/po_photo/2026/09/132838597-6e9c3f46-44cd-4f89-ac44-a4a11ae24968-438106_17-09-2026…",
  "price": 90.14,
  "title": "Alternador MERCEDES-BENZ CLASE C T-Model (S204) C 300 CDI 4-matic Diésel",
  "images": [
    "https://opisto-prod-pic.opisto.s3.eu-west-1.bso.st/6360/po_photo/2026/09/132838597-6e9c3f46-44cd-4f89-ac44-a4a11ae24968-438106_17-09-2026…"
  ],
  "seller": {
    "id": "example",
    "name": "example",
    "rating": 0,
    "review_count": 0
  },
  "premium": false,
  "vehicle": {
    "vin": "WDD2042921F000000",
    "fuel": "Diésel",
    "brand": "MERCEDES",
    "color": "Gris",
    "doors": 5,
    "model": "CLASSE C 204 PHASE 1 BREAK",
    "range": "CLASSE C 204",
    "finish": "CLASE C T-Model (S204)",
    "gearbox": "No especificada",
    "mileage": null,
    "engine_cc": 2987,
    "color_code": null,
    "engine_code": "OM 642.832",
    "horse_power": 231,
    "gearbox_code": "AUTOMATICO",
    "first_registration": null
  },
  "category": "Alternador",
  "currency": "EUR",
  "in_stock": true,
  "quantity": 1,
  "condition": 0,
  "description": "ALTERNADOR para MERCEDES-BENZ CLASE C T-Model (S204) C 300 CDI 4-matic (204.292) / A6421540402 / 2771145 A6421540402 LP : 90184",
  "price_ex_vat": 74.5,
  "shipping_cost": 10.84,
  "warranty_months": 12,
  "compare_at_price": null,
  "manufacturer_price": null,
  "discount_percentage": null,
  "shipping_delay_days": 3,
  "manufacturer_reference": "A6421540402"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `sold` | boolean |  |
| `brand` | string |  |
| `image` | string |  |
| `price` | number |  |
| `title` | string |  |
| `images` | string[] |  |
| `seller` | object |  |
| `seller.id` | string |  |
| `seller.name` | string |  |
| `seller.rating` | number |  |
| `seller.review_count` | integer |  |
| `premium` | boolean |  |
| `vehicle` | object |  |
| `vehicle.vin` | string |  |
| `vehicle.fuel` | string |  |
| `vehicle.brand` | string |  |
| `vehicle.color` | string |  |
| `vehicle.doors` | integer |  |
| `vehicle.model` | string |  |
| `vehicle.range` | string |  |
| `vehicle.finish` | string |  |
| `vehicle.gearbox` | string |  |
| `vehicle.mileage` | null |  |

## Opisto Search API

Search Opisto used auto parts by keyword or search URL. Omitting region uses the French storefront. Pass es or it for Spain or Italy.

`GET | POST https://api.piloterr.com/v2/opisto/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, or a full Opisto search URL. A product URL returns `400`. A keyword is searched on `region` (default `fr`). A full URL selects its own market and `region` is ignored. URL-encode this value when it contains `?` o… |
| `page` | number | — | Page number, from 1. Overrides the page already present in the path (`page-2` or `pagina-2`). Omit it to keep the URL page, or to request page 1 for a keyword. |
| `region` | string | — | Storefront for a keyword: `fr` (default), `es` or `it`. Ignored when `query` is a full URL. Any other value returns `400`. |
| `return_page_source` | boolean | — | When `true`, returns `{ "result": "<html>" }` instead of the parsed JSON. Default `false`. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/opisto/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "A6421540402",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type OpistoSearch = {
  results?: {
    id?: string;
    url?: string;
    brand?: string;
    color?: unknown;
    image?: string;
    price?: number;
    title?: string;
    seller?: {
      id?: string;
      name?: string;
      rating?: number;
    };
    premium?: boolean;
    vehicle?: string;
    currency?: string;
    condition?: number;
    reference?: string;
    references?: string[];
    price_ex_vat?: number;
    shipping_cost?: number;
    warranty_months?: number;
    discount_percentage?: unknown;
    shipping_delay_days?: number;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "A6421540402",
});

const response = await fetch(`https://api.piloterr.com/v2/opisto/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as OpistoSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/opisto/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "A6421540402"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "132838597",
      "url": "https://www.opisto.com/es/auto/ficha-del-producto/132838597/alternador-mercedes-benz-clase-c",
      "brand": "MERCEDES-BENZ",
      "color": null,
      "image": "https://cdn.opisto.fr/img/s3-v2/6360/po_photo/2026/09/132838597-1e1f79d1-97fb-48b3-9464-6fbd5e787d51-438105_17-09-2026-07-52_s.jpg",
      "price": 90.14,
      "title": "Alternador",
      "seller": {
        "id": "example",
        "name": "example",
        "rating": 0
      },
      "premium": false,
      "vehicle": "MERCEDES-BENZ CLASE C T-Model (S204) Diésel 2987 cm³",
      "currency": "EUR",
      "condition": 0,
      "reference": "A6421540402",
      "references": [
        "A6421540402"
      ],
      "price_ex_vat": 75.33,
      "shipping_cost": 10.84,
      "warranty_months": 12,
      "discount_percentage": null,
      "shipping_delay_days": 3
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 31,
    "total_pages": 1,
    "total_results": 31
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].brand` | string |  |
| `results[].color` | null |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].seller` | object |  |
| `results[].premium` | boolean |  |
| `results[].vehicle` | string |  |
| `results[].currency` | string |  |
| `results[].condition` | integer |  |
| `results[].reference` | string |  |
| `results[].references` | string[] |  |
| `results[].price_ex_vat` | number |  |
| `results[].shipping_cost` | number |  |
| `results[].warranty_months` | integer |  |
| `results[].discount_percentage` | null |  |
| `results[].shipping_delay_days` | integer |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Opisto plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Opisto?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/opisto/product` **100**, `/v2/opisto/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Opisto API return?

Each endpoint returns structured JSON: **Opisto Product** — `id`, `url`, `sold`, `brand`, `image`, `price`; **Opisto Search** — `results[]`, `results[].id`, `results[].url`, `results[].brand`, `results[].color`, `results[].image`.

### How do I paginate Opisto results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I target a specific country or language?

Yes, use `region` — see the parameter tables above for accepted values.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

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

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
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

<sub>Opisto is a trademark of its respective owner. This repository is not affiliated with or endorsed by Opisto. Examples are released under the MIT license.</sub>
