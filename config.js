// Cloud sync settings. Leave both blank and the app works on its own, saving only in this browser.
// The publishable key is meant to be public: row-level security on the budgets table is what protects each person's data.
// USE_CODE: set to true only after the Supabase email template includes {{ .Token }} (needs a custom email sender).
window.BUDGET_CONFIG = {
  SUPABASE_URL: 'https://uzuesptrvivzknjklhys.supabase.co',
  SUPABASE_ANON_KEY: 'sb_publishable_21yowQMolSgatJSY86P2Sg_9jAOCHR_',
  USE_CODE: false
};
