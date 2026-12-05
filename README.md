# The Valley EMS — Standard Operating Procedures

This repository hosts the independent EMS SOP handbook and management panel.

## Files
- `index.html` — public EMS SOP handbook
- `admin.html` — EMS management panel
- `supabase-config.js` — EMS-only Supabase project credentials
- `supabase-schema.sql` — EMS database schema and initial department/division categories
- `seed-ems-sections.sql` — creates the 12 agreed EMS section headings as unpublished drafts
- `supabase-access-approval.sql` — Super Owner access approval controls

## Important setup
EMS must use its **own Supabase project**. Do not paste the LSPD project's URL or key here.

1. Create a new Supabase project for EMS.
2. Run all of `supabase-schema.sql` in that project's SQL Editor.
3. Run `supabase-access-approval.sql` after the schema.
4. The schema creates the four EMS departments and the 12 blank EMS draft headings automatically. `seed-ems-sections.sql` is only a backup if you need to restore missing headings.
5. Add the new EMS project's URL and anon/publishable key to `supabase-config.js`.
6. Enable GitHub Pages for the `main` branch, root folder.
7. Create your EMS account through the management login, then use the one-time bootstrap SQL comment at the bottom of `supabase-access-approval.sql` to make your account Super Owner.

The 12 EMS headings are created as blank, unpublished drafts so no policy wording is invented. FTO, SWAT Medics, and Air 1 are intentionally left empty until their sections are prepared. Publish EMS sections through the management panel only after their wording is ready.

## Publish the complete standard EMS handbook

The original 12-section EMS handbook is stored in `publish-ems-handbook.sql`. After running `supabase-schema.sql` in the EMS Supabase project, open this publishing script in the Supabase SQL Editor and run the entire file. It updates and publishes only the 12 rows belonging to the `ems` department. It does not add content to FTO, SWAT Medics, or Air 1.

The final SELECT in the script verifies the 12 EMS sections and their publication status. The public handbook reads published sections from Supabase.
