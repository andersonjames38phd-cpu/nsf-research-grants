"""NSF Research Grants - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# SBIR awards in the last 90 days
run = client.actor("Turboextract/nsf-research-grants").call(run_input={
    "awardedWithinDays": 90,
    "programs": [
        "SBIR"
    ],
    "maxResults": 200
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("organization"), item.get("amountObligated"), item.get("title"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
