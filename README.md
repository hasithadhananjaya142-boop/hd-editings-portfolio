# HD Editings Portfolio — starter website

## Included
- `index.html`: responsive portfolio website
- `admin.html`: local preview uploader
- `supabase_setup.sql`: optional database schema for a future cloud uploader

## Important upload limitation
The included admin uploader stores images in the current browser's local storage. It is a preview workflow only; it does **not** sync to a hosted website, another device, or another browser. Do not treat it as a production CMS.

## Hosting
This is a static website and can be deployed to Vercel:
1. Create/sign in to a Vercel account.
2. Import this folder from a GitHub repository, or use Vercel's CLI.
3. Keep the project root as the folder containing `index.html`.
4. Deploy. Vercel will provide a public `*.vercel.app` URL.

## Enable permanent uploads before public launch
To allow you to add images from any device and have them appear on the live site, connect Supabase (or Firebase):
1. Create a Supabase project.
2. Create a public Storage bucket named `portfolio`.
3. Create a `projects` table using `supabase_setup.sql`.
4. Enable Supabase Auth for the admin account.
5. Replace the localStorage functions in `index.html` and `admin.html` with authenticated Supabase Storage uploads and database reads.
6. Add Row Level Security policies so public visitors can read published projects, while only your authenticated admin can upload, edit, or delete them.

Do not put a Supabase service-role key in browser code. Only the anon/publishable key belongs in a frontend, protected by proper RLS policies.

## Before launch
Replace the placeholder contact email in `index.html` with your real email or WhatsApp link. Add your own project images through the cloud-enabled admin after setup.
