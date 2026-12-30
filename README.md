<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=opisto-scraper"><img src="images/banner.png" alt="Opisto Scraper API by Piloterr – scrape Opisto data as JSON" width="100%"></a>
</p>

# Opisto Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=opisto-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Opisto Scraper API** lets you extract public data from Opisto as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Opisto Product API** — Get one used car part from Opisto by URL or id: price, references, donor vehicle, seller, shipping and photos, to check a part before buying it.
- **Opisto Search API** — Search used car parts on Opisto by keyword, reference or search URL: price, donor vehicle, references, seller and shipping, with pagination.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Opisto Product API](#opisto-product-api) | `/v2/opisto/product` | 100 | Get one used car part from Opisto by URL or id |
| [Opisto Search API](#opisto-search-api) | `/v2/opisto/search` | 100 | Search used car parts on Opisto by keyword, reference or search URL |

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

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=opisto-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Opisto Product API

Get one used car part from Opisto by URL or id: price, references, donor vehicle, seller, shipping and photos, to check a part before buying it.

`GET | POST https://api.piloterr.com/v2/opisto/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Product URL from opisto.fr or opisto.com, or a numeric Opisto id. A search URL returns 400. A bare id uses region. |
| `region` | string | — | Storefront used when query is a bare id: fr (default), es or it. Ignored when query is a URL. Any other value returns 400 with a bare id. |
| `return_page_source` | boolean | — | When true, returns the raw HTML of the page in result instead of the parsed fields. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/opisto/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.opisto.fr/fr/auto/fiche-produit/63617143/alternateur-renault-clio-4-2018",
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
    mileage?: number;
    engine_cc?: number;
    color_code?: string;
    engine_code?: string;
    horse_power?: number;
    gearbox_code?: string;
    first_registration?: string;
  };
  category?: string;
  currency?: string;
  in_stock?: boolean;
  quantity?: number;
  condition?: number;
  description?: unknown;
  price_ex_vat?: number;
  shipping_cost?: number;
  warranty_months?: number;
  compare_at_price?: number;
  manufacturer_price?: number;
  discount_percentage?: number;
  shipping_delay_days?: number;
  manufacturer_reference?: string;
};

const params = new URLSearchParams({
  "query": "https://www.opisto.fr/fr/auto/fiche-produit/63617143/alternateur-renault-clio-4-2018",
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

{"query": "https://www.opisto.fr/fr/auto/fiche-produit/63617143/alternateur-renault-clio-4-2018"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "63617143",
  "url": "https://www.opisto.fr/fr/auto/fiche-produit/63617143/alternateur-renault-clio-4-2018",
  "sold": false,
  "brand": "RENAULT",
  "image": "https://opisto-prod-opimedia.opisto.s3.eu-west-1.bso.st/Pictures/5853/2022_12/Piece-Alternateur-8200654541-RENAULT-CLIO-4-PHASE-2-34d67c5…",
  "price": 24.5,
  "title": "Alternateur RENAULT CLIO 4 PHASE 2 Essence",
  "images": [
    "https://opisto-prod-opimedia.opisto.s3.eu-west-1.bso.st/Pictures/5853/2022_12/Piece-Alternateur-8200654541-RENAULT-CLIO-4-PHASE-2-34d67c5…",
    "https://opisto-prod-opimedia.opisto.s3.eu-west-1.bso.st/Pictures/5853/2022_12/Piece-Alternateur-8200654541-RENAULT-CLIO-4-PHASE-2-42c2dd1…"
  ],
  "seller": {
    "id": "example",
    "name": "example",
    "rating": 0,
    "review_count": 0
  },
  "premium": true,
  "vehicle": {
    "vin": "VF15RSN0A60000000",
    "fuel": "Essence",
    "brand": "RENAULT",
    "color": "Blanc",
    "doors": 5,
    "model": "CLIO 4 PHASE 2",
    "range": "CLIO 4",
    "finish": "CLIO 4 PHASE 2 1.2i - 16V",
    "gearbox": "Manuelle",
    "mileage": 77910,
    "engine_cc": 1149,
    "color_code": "369",
    "engine_code": "D4F_740",
    "horse_power": 75,
    "gearbox_code": "JH3_367",
    "first_registration": "2018-04-12"
  },
  "category": "Alternateur",
  "currency": "EUR",
  "in_stock": true,
  "quantity": 1,
  "condition": 0,
  "description": null,
  "price_ex_vat": 22.27,
  "shipping_cost": 0,
  "warranty_months": 12,
  "compare_at_price": null,
  "manufacturer_price": 607.25,
  "discount_percentage": null,
  "shipping_delay_days": 3,
  "manufacturer_reference": "8200654541"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Opisto product id. |
| `url` | string | Product page URL. |
| `sold` | boolean | True when Opisto marks the part as sold. |
| `brand` | string | Brand of the donor vehicle. |
| `image` | string | First picture URL. |
| `price` | number | Price to pay in EUR, VAT included. |
| `title` | string | Title of the part. |
| `images` | string[] | All picture URLs. |
| `seller` | object | Seller id, name, rating and review_count. |
| `seller.id` | string |  |
| `seller.name` | string |  |
| `seller.rating` | number |  |
| `seller.review_count` | integer |  |
| `premium` | boolean | True when the listing carries the premium label. |
| `vehicle` | object | Donor vehicle: brand, range, model, finish, first_registration, mileage, engine_cc, fuel, gearbox, gearbox_code, color, color_code, engine_code, vin, doors, hor |
| `vehicle.vin` | string |  |
| `vehicle.fuel` | string |  |
| `vehicle.brand` | string |  |
| `vehicle.color` | string |  |
| `vehicle.doors` | integer |  |
| `vehicle.model` | string |  |
| `vehicle.range` | string |  |
| `vehicle.finish` | string |  |
| `vehicle.gearbox` | string |  |
| `vehicle.mileage` | integer |  |

## Opisto Search API

Search used car parts on Opisto by keyword, reference or search URL: price, donor vehicle, references, seller and shipping, with pagination.

`GET | POST https://api.piloterr.com/v2/opisto/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, manufacturer reference or full Opisto search URL. A product URL returns 400. |
| `page` | number | — | Page number from 1. Replaces the page of a search URL. Default: the page of the URL, else 1. |
| `region` | string | — | Storefront for a keyword: fr (default), es or it. Ignored when query is a URL. Any other value returns 400 with a keyword. |
| `return_page_source` | boolean | — | When true, returns the raw HTML of the page in result instead of the parsed fields. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/opisto/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "alternateur clio",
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
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "alternateur clio",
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

{"query": "alternateur clio"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "63617143",
      "url": "https://www.opisto.fr/fr/auto/fiche-produit/63617143/alternateur-renault-clio-4-2018",
      "brand": "RENAULT",
      "color": null,
      "image": "https://cdn.opisto.fr/img/opi-media/Pictures/5853/2022_12/Piece-Alternateur-8200654541-RENAULT-CLIO-4-PHASE-2-76c0fee7da98e6ecdae072d003c…",
      "price": 24.5,
      "title": "Alternateur",
      "seller": {
        "id": "example",
        "name": "example",
        "rating": 0
      },
      "premium": false,
      "vehicle": "RENAULT CLIO 4 PHASE 2 1.2i - 16V Essence 1149 cm³",
      "currency": "EUR",
      "condition": 0,
      "reference": "8200654541",
      "references": [
        "8200654541"
      ],
      "price_ex_vat": 23.18,
      "shipping_cost": 0,
      "warranty_months": 12,
      "discount_percentage": null,
      "shipping_delay_days": 3
    },
    {
      "id": "78417084",
      "url": "https://www.opisto.fr/fr/auto/fiche-produit/78417084/alternateur-renault-clio-2-2001",
      "brand": "RENAULT",
      "color": null,
      "image": "https://cdn.opisto.fr/img/opi-media/Pictures/4659/2023_12/Piece-Alternateur-8200660045-RENAULT-CLIO-2-PHASE-2-ab35663cd10c1e7799ba03d390d…",
      "price": 26.65,
      "title": "Alternateur",
      "seller": {
        "id": "example",
        "name": "example",
        "rating": 0
      },
      "premium": false,
      "vehicle": "RENAULT CLIO 2 PHASE 2 1.2i - 8V Essence 1149 cm³",
      "currency": "EUR",
      "condition": 0,
      "reference": "8200660045",
      "references": [
        "8200660045"
      ],
      "price_ex_vat": 25.14,
      "shipping_cost": 0,
      "warranty_months": 12,
      "discount_percentage": null,
      "shipping_delay_days": 10
    }
  ],
  "pagination": {
    "next": "https://www.opisto.fr/fr/auto/pieces-occasion/toutes-pieces/toutes-marques/page-2?q=alternateur+clio",
    "page": 1,
    "per_page": 48,
    "total_pages": 99,
    "total_results": 4720
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Parts of the page: id, url, title, brand, vehicle, image, price, price_ex_vat, currency, discount_percentage, condition, warranty_months, color, reference, refe |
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
| `results[].shipping_cost` | integer |  |
| `results[].warranty_months` | integer |  |
| `results[].discount_percentage` | null |  |
| `results[].shipping_delay_days` | integer |  |
| `pagination` | object | page, per_page (parts on this page), total_results, total_pages and next (URL of the next page, null on the last one). |
| `pagination.next` | string |  |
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
- **One API key, hundreds of sources** — Opisto plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=opisto-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Opisto?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/opisto/product` **100**, `/v2/opisto/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=opisto-scraper) for plans.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=opisto-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=opisto-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=opisto-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=opisto-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Opisto is a trademark of its respective owner. This repository is not affiliated with or endorsed by Opisto. Examples are released under the MIT license.</sub>
