# Google Autocomplete Scraper: A-Z, Questions ($0.10/1k)

This Google Autocomplete scraper turns a few seed keywords into a long list of keyword suggestions you can export. For each seed it asks the autocomplete endpoint, then expands the seed with every letter and digit (a-z, 0-9), 14 question words and, if you switch them on, prepositions and commercial modifiers. With `depth` 2 or 3 it repeats the process on the suggestions it finds. It works for Google Search, YouTube, Google Shopping, Google News and Google Images, in the language and country you choose.

It is built for SEO and content planning, PPC, product research and anyone who needs long-tail keywords in a spreadsheet instead of typing them into a search box one by one. One row is one unique suggestion with the seed it came from, the exact query sent, the expansion that produced it, its rank, Google's relevance score and type, the depth level, the source, the locale and `scrapedAt`.

**Where it runs:** [https://apify.com/graphphd/google-autocomplete-scraper](https://apify.com/graphphd/google-autocomplete-scraper) on the Apify platform. **Price:** $0.10 per 1,000 suggestions, plus $0.001 per run; the same on every Apify plan, and the free plan's monthly credit is enough for a first run. You pay for rows saved to the dataset, nothing else.

This repository holds ready-to-run examples for calling the Actor from Python, Node.js, curl and a schedule, plus example inputs and a redacted sample of the output. The Actor's own documentation (every field, FAQ, limits) is on the Store page.

## Quick start

1. Create a free Apify account and copy the API token from **Settings → API & Integrations**.
2. Put the token in the `APIFY_TOKEN` environment variable.
3. Run one of the examples. Each one reads [`input.example.json`](input.example.json), starts the Actor, waits for it to finish and prints the first rows.

**Python**

```bash
pip install apify-client
python examples/run.py
```

**Node.js**

```bash
cd examples && npm install
node run.mjs
```

**curl** (one call that runs the Actor and returns the dataset as CSV):

```bash
bash examples/run.sh
```

No code: open the [Store page](https://apify.com/graphphd/google-autocomplete-scraper), paste the same input into the form and press **Start**. The results appear under **Storage → Dataset**, downloadable as JSON, CSV or Excel.

## Example input

```json
{
  "keywords": [
    "web scraping",
    "price tracker"
  ],
  "languages": [
    "en"
  ],
  "countries": [
    "us"
  ],
  "expandAlphabet": true,
  "expandQuestions": true,
  "depth": 1,
  "maxSuggestionsPerKeyword": 200,
  "maxResults": 400
}
```

### Input fields

| Field | Type | Default | What it does |
|---|---|---|---|
| `keywords` (required) | list | prefilled: `["web scraping", "crm software"]` | Seed keywords; each one is expanded into suggestions. |
| `language` | string | `"en"` | Language code for results. |
| `country` | string | prefilled: `"us"` | Two-letter code, e.g. us, gb, de. Empty = Google default. |
| `languages` | list |  | Optional list of language codes, e.g. en, de, fr. Every seed is expanded once per language and country combination; overrides the single language above. |
| `countries` | list |  | Optional list of country codes, e.g. us, gb, de. Combined with the languages list; overrides the single country above. |
| `source` | choice | `"google"` | Which suggestions to collect: web search, YouTube, Shopping, News or Images. |
| `expandAlphabet` | boolean | `true` | Queries 'keyword a', 'keyword b', ... (36 extra requests per keyword). |
| `expandQuestions` | boolean | `true` | how, what, why, when, where, which, who, can, is, are, does, do, should, will. |
| `expandPrepositions` | boolean | `false` | for, with, without, vs, near, to, like... |
| `expandModifiers` | boolean | `false` | best, cheap, free, online, review, alternative, price... |
| `depth` | integer | `1` | 1 = suggestions for the seeds; 2 = also suggestions for each found suggestion (grows fast). |
| `concurrency` | integer | `5` | How many requests run in parallel. Lower it if the source starts blocking. |
| `requestDelaySecs` | integer | `0` | Pause between requests in seconds; raise it if the source starts blocking. |
| `maxSuggestionsPerKeyword` | integer | `0` | Cap per seed keyword (and per language/country combination). |
| `maxResults` | integer | `5000` | Stop after saving this many rows in total. You pay per row saved. |
| `onlyNew` | boolean | `false` | Remember the suggestions you already received for each seed and save only the ones not seen before. |
| `stateName` | string |  | Optional. Separate onlyNew memories for different schedules or seed sets, e.g. brand-terms. |

`proxyConfiguration` (Apify Proxy settings) is also accepted; the Store page says when it helps.

## Only new rows on every run

Switch on `onlyNew` and give the watch a `stateName`. The Actor remembers what it already delivered under that name and the next run saves only rows it has not seen before, so a daily schedule produces a clean stream of new suggestions without duplicates. Skipped rows are not charged. The second example input does exactly that:

```json
{
  "keywords": [
    "web scraping",
    "price tracker"
  ],
  "languages": [
    "en"
  ],
  "countries": [
    "us"
  ],
  "expandAlphabet": true,
  "expandQuestions": true,
  "depth": 1,
  "maxSuggestionsPerKeyword": 200,
  "maxResults": 400,
  "onlyNew": true,
  "stateName": "keyword-watch"
}
```

To start over, run with a new `stateName`.

## Output

One row per suggestion. Fields in the sample: `country`, `keyword`, `language`, `level`, `modifier`, `query`, `rank`, `relevance`, `scrapedAt`, `searchUrl`, `source`, `suggestType`, `suggestion`.

[`output.sample.json`](output.sample.json) holds a few real rows from a recent run, with personal fields blanked and long texts shortened.

**Full sample dataset:** [Google autocomplete suggestions for 100 software, AI and fintech seed keywords (December 2026)](https://huggingface.co/datasets/wferewrgg/google-autocomplete-commercial-keywords-2026-12) on Hugging Face: 14,866 suggestions for 100 seeds from one collection with this Actor, with the input in the dataset card.

## Run it on a schedule

In Apify Console open the Actor, choose **Schedules**, pick the interval and save the input. Add a webhook or an integration (Slack, email, Google Sheets, Make, Zapier, n8n) under **Integrations** to get the new rows where you work. The [Apify integrations docs](https://docs.apify.com/platform/integrations) list the options.

## Notes

- Source: Google's public autocomplete endpoint. Use the data in line with the source's terms and the law that applies to you.
- Questions and problems: open an issue in this repository or use the **Issues** tab on the Store page.
- More Actors by the same author: [github.com/graph-lgtm](https://github.com/graph-lgtm) and [apify.com/graphphd](https://apify.com/graphphd).

## License

The examples in this repository are MIT licensed. The Actor itself runs on Apify and is not part of this repository.
