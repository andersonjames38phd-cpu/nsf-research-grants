// NSF Research Grants - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Battery research awards this year
const run = await client.actor('Turboextract/nsf-research-grants').call({
    "awardedWithinDays": 365,
    "keywords": [
        "battery",
        "energy storage"
    ],
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.organization, item.amountObligated, item.title);
}
