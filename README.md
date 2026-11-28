# Budget Tracker

A monthly budget tracker you can use in any browser or install on your phone or computer.

Live site: https://ajhoward96-ops.github.io/budget-tracker/

## Features
- Current month and year shown automatically, with arrows to move between months
- Subscriptions: tap "+ Add subscription" for each one (name, due date, amount)
- Shopping and Entertainment: tap "+ Add purchase" or "+ Add entertainment" (name, date, amount); both count toward total spent
- Bills: tap "+ Add bill" and pick from a dropdown (WiFi, Water, Gas, Electricity, Rent, Car insurance, Phone bill, Other)
- Live totals for subscriptions, bills, expenses, income and remaining balance
- Repeating rows: tap the repeat button on a subscription, bill or savings entry and it appears in each new month until you turn it off
- Savings: add or take out money each month; added savings come out of the remaining balance, and a running total shows up or down per month
- Past months list with a quick balance for each
- Installable (Add to Home Screen) and works offline
- Optional log in (email and password) with automatic sync across devices (see `SUPABASE_SETUP.md`)
- Two looks, Classic and Fun, switchable from the header or the log-in screen (remembered per device)
- Phone-friendly layout with the summary at the top

## How data is stored
- By default each person's budget stays in their own browser and never leaves the device.
- If sync is turned on and someone signs in, their months are also saved to their own account. Row-level security means nobody can see anyone else's budget.

## Files
- `index.html` the whole app
- `config.js` Supabase URL and anon key (blank means sync is off)
- `manifest.webmanifest`, `sw.js`, `icons/` install and offline support
- `supabase-setup.sql`, `SUPABASE_SETUP.md` one-time cloud sync setup

## Run locally
    python3 -m http.server 8000

Then open http://localhost:8000
