# NSF Research Grants: New Awards and University Funding Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/nsf-research-grants)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20award-brightgreen)](#pricing)

**Export new National Science Foundation awards with title, award ID, organization, address, city, state, ZIP, phone, UEI, principal investigator, directorate, division, program, funding program, award type, amount obligated, estimated total, award date, start and end dates, congressional district and abstract.** Filter by date, keyword, state, organization, program, directorate or amount. No API key.

NSF made 6,890 awards in the last 12 months and 131 in the last 30 days. Most awards land from June to September, ahead of the end of the federal fiscal year.

**Try it now →** [apify.com/Turboextract/nsf-research-grants](https://apify.com/Turboextract/nsf-research-grants)

---

## Why this exists

- NSF Award Search is built for looking up one award, not for exporting new ones.
- The API returns 25 awards per page with US style dates and raw program codes.
- Finding which universities and startups just got funded takes manual work.
- Research suppliers and SBIR consultants need new awards in one clean sheet.

---

## Who this is for

- **Lab and research suppliers** selling equipment, software and services to funded teams
- **University sales teams** finding departments with new money
- **SBIR consultants** tracking small companies with NSF funding
- **Investors** watching deep tech startups with SBIR grants
- **Research offices and analysts** studying funding by topic and state

---

## What you get

```json
{
  "awardId": "2551699",
  "title": "SHF: Towards A Foundational Theory of Algorithmic Lower Bounds in Query Models",
  "organization": "Trustees of Boston University",
  "orgCity": "Boston",
  "orgState": "MA",
  "orgUei": "THL6A6JLE1S7",
  "principalInvestigator": "Marco G Gaboardi",
  "directorateCode": "CISE",
  "division": "Software & Systems Foundations",
  "program": "QUANTUM COMPUTING, PROGRAMMING LANGUAGES",
  "awardType": "Standard Grant",
  "amountObligated": 849999,
  "estimatedTotal": 849999,
  "awardDate": "2026-12-04",
  "startDate": "2027-01-01",
  "endDate": "2030-12-31",
  "abstract": "Computer science is largely driven by the search for efficient algorithms for computational problems. This search is complemented and guided by lower bounds, wh...",
  "url": "https://www.nsf.gov/awardsearch/showAward?AWD_ID=2551699"
}
```

The sample is shortened. Rows also include the organization address, ZIP, phone, parent UEI, full directorate name, funding program, congressional district and place of performance.

---

## How it works

```mermaid
flowchart LR
    A[Date range and filters] --> B[NSF Awards API] --> C[Week by week, newest first] --> D[Organization and program fields] --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Awarded within days**, like 30.
3. Add **Keywords**, like `quantum`, or **Programs**, like `SBIR`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~nsf-research-grants/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"awardedWithinDays": 90, "programs": ["SBIR"], "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/nsf-research-grants").call(run_input={"keywords": ["battery", "energy storage"], "awardedWithinDays": 365})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["organization"], row["amountObligated"], row["title"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `awardedWithinDays` | 30 | Awards made in the last N days |
| `keywords` | – | Words in title or abstract |
| `states` | – | Two letter state |
| `organizations` | – | Part of the organization name |
| `programs` | – | Part of the program name, like SBIR |
| `directorates` | – | CISE, ENG, BIO, MPS, TIP and so on |
| `minAmount` | 0 | Skip smaller awards |
| `includeAbstract` | true | Add the abstract |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per award delivered.** 1,000 awards cost $2.

| Option | 1,000 awards |
|---|---|
| **NSF Research Grants** | **$2** |
| Research funding databases | $1,000s per year |
| Searching NSF Award Search by hand | hours |

---

## Common use cases

- **Sales prospecting**: teams with fresh funding for equipment and software
- **SBIR tracking**: small companies with NSF Phase I and Phase II grants
- **Territory planning**: awards by state, university and program
- **Topic monitoring**: new projects on quantum, AI, batteries or climate
- **Datasets**: research funding data for analysis or AI

---

## Tips for best results

- Use **Programs** `SBIR` to find startups with non dilutive funding.
- Run with **Awarded within days** at 120 in October to catch the end of fiscal year rush.
- Pair with NIH Research Grants to cover both big federal research funders.

---

## Pairs well with

- [NIH Research Grants](https://apify.com/Turboextract/nih-research-grants): new NIH awards
- [Grants.gov Opportunities](https://apify.com/Turboextract/grants-gov-opportunities): open federal grant calls
- [arXiv Papers](https://apify.com/Turboextract/arxiv-papers): new research papers

---

## FAQ

**Do I need a key?** No. The actor uses the public NSF Awards API.

**How fresh is the data?** NSF adds awards daily, usually within a day or two of the award.

**Are emails included?** No. Investigator and program officer emails are left out.

**Why are there so few awards in winter?** NSF makes most awards in summer, before the fiscal year ends on 30 September.

**Can I get older awards?** Yes. Set Awarded within days up to 1,095.

---

## SEO keywords

NSF awards database export, NSF grants scraper, new NSF awards list, research funding leads, university grant data, SBIR awards NSF, NSF Award Search API, science grants dataset

---

## Support

- Actor page: https://apify.com/Turboextract/nsf-research-grants
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
