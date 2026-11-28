# Turning on cloud sync

Sync is optional. Without it, the app saves each person's budget in their own browser.

1. **Create a project** at https://supabase.com (free tier is fine).
2. **Create the table.** SQL Editor, new query, paste `supabase-setup.sql`, Run.
3. **Allow the site URL.** Authentication, URL Configuration:
   - Site URL: `https://ajhoward96-ops.github.io/budget-tracker/`
   - Redirect URLs: add the same address.
4. **Show the sign-in code in the email** (needed so the installed phone app can sign in without the link).
   Authentication, Email Templates, Magic Link. Add a line such as `Your code is: {{ .Token }}` to the body, then Save.
5. **Copy your keys.** Project Settings, API. Put the Project URL and the `anon` public key in `config.js`.
   The anon key is meant to be public. The row-level security policies from step 2 are what protect each person's data. Never put the `service_role` key in this repo.
6. Commit and push `config.js`. A "Sync" button then appears in the app.

## Notes
- Supabase's built-in email sender is limited to a few emails per hour. If family and friends will sign in, set up a custom SMTP sender under Authentication, Emails.
- Signing out removes the budget from that device (it stays in the account), so shared computers don't mix people's data.
