# KNOVATE — Learning & Educational Community

A responsive, invite-only learning community founded by Sumaiyah Fat-hi Gurnah.

## Features
- Invite-only email magic-link authentication
- Owner-managed member invitations and account access
- Learning rooms, courses, modules and lessons
- Course completion tracking
- Resource library with private Supabase Storage
- Community posts, study notes and events
- Owner dashboard and learner workspace

## Stack
Static HTML/CSS/JavaScript, Supabase Auth/Postgres/Storage/Edge Functions, GitHub and Vercel.

## Supabase
The browser uses the public publishable key in `supabase-config.js`; never put a service-role key in frontend files. The database schema is in `supabase/schema.sql`. Deploy the `invite-member` and `manage-member` Edge Functions after setting the `SUPABASE_SERVICE_ROLE_KEY` secret in Supabase. Public signups should remain disabled. Create the founder account in Supabase Auth, then promote the matching profile to `owner` using the SQL editor.

## Deploy
Import this GitHub repository into Vercel. Use the repository root as the output directory; `vercel.json` rewrites `/` to `KNOVATE.html`.
