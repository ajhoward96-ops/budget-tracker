# Budget Tracker

A single-file monthly budget tracker. Open `index.html` in any browser.

## Features
- Current month and year shown automatically, with arrows to move between months
- 10 subscription rows (name, due date, amount)
- Bills section: WiFi, Water, Gas, Electricity, Rent, Car insurance, Phone bill, Other
- Live totals for subscriptions, bills, expenses, income and remaining balance
- Auto-saves each month in the browser (localStorage) and lists past months

## Run locally
Double-click `index.html`, or serve the folder:

    python3 -m http.server 8000

## Next steps
- Host on GitHub Pages or Netlify as a website
- Move storage from localStorage to a database (e.g. Supabase) so data syncs across devices
- Wrap as an installable app (PWA manifest + service worker)
