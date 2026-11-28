# Turning on cloud sync

Sync is optional. Without it, the app saves each person's budget in their own browser.

1. **Create a project** at https://supabase.com (free tier is fine).
2. **Create the table.** SQL Editor, new query, paste `supabase-setup.sql`, Run.
3. **Allow the site URL.** Authentication, URL Configuration:
   - Site URL: `https://ajhoward96-ops.github.io/budget-tracker/`
   - Redirect URLs: add the same address.
4. **Sign-in method.** People log in with an email and a password they choose (Authentication, Sign In / Providers, Email). To let people create an account and log in straight away with no email step, turn off "Confirm email" there. Leave it on if you prefer to verify addresses (this needs a custom email sender because the built-in one sends only a few emails an hour).
5. **Copy your keys.** Project Settings, API. Put the Project URL and the `anon` public key in `config.js`.
   The anon key is meant to be public. The row-level security policies from step 2 are what protect each person's data. Never put the `service_role` key in this repo.
6. Commit and push `config.js`. A "Sync" button then appears in the app.

## Notes
- With "Confirm email" off no emails are sent. With it on, Supabase's built-in sender is limited to a few emails per hour.
- Signing out removes the budget from that device (it stays in the account), so shared computers don't mix people's data.
