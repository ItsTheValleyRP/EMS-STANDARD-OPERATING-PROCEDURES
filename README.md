# The Valley EMS — Standard Operating Procedures

This repository hosts the independent EMS SOP handbook and management panel.

## Files
- `index.html` — public EMS SOP handbook
- `admin.html` — EMS management panel
- `supabase-config.js` — EMS-only Supabase project credentials
- `supabase-schema.sql` — EMS database schema and initial department/division categories
- `supabase-access-approval.sql` — Super Owner access approval controls

## Important setup
EMS must use its **own Supabase project**. Do not paste the LSPD project's URL or key here.

1. Create a new Supabase project for EMS.
2. Run all of `supabase-schema.sql` in that project's SQL Editor.
3. Run `supabase-access-approval.sql` after the schema.
4. Add the new EMS project's URL and anon/publishable key to `supabase-config.js`.
5. Enable GitHub Pages for the `main` branch, root folder.
6. Create your EMS account through the management login, then use the one-time bootstrap SQL comment at the bottom of `supabase-access-approval.sql` to make your account Super Owner.

The public handbook starts without invented EMS policy text. Publish the approved EMS SOP sections through the management panel when the source wording is ready.
