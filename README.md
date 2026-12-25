# HD Editings Portfolio — Supabase cloud uploader

## What changed
- `index.html` reads published projects from Supabase and displays their public images.
- `admin.html` provides Supabase email/password sign-in, image upload, publishing, listing and deletion.
- `supabase-config.js` holds the Project URL and Publishable key.
- Contact email updated to `hasithadhananjaya141@gmail.com`.

## 1. Add your Supabase browser configuration
Open `supabase-config.js` and replace:
- `PASTE_YOUR_SUPABASE_PROJECT_URL_HERE`
- `PASTE_YOUR_SUPABASE_PUBLISHABLE_KEY_HERE`

Use the Project URL and Publishable key from your Supabase dashboard. A publishable key is intended for frontend use. NEVER use a Secret key or service_role key in this file.

## 2. Supabase setup expected by this version
The app expects:
- Public Storage bucket: `portfolio-images`
- Table `public.projects` with columns:
  `id`, `title`, `category`, `description`, `image_path`, `published`, `created_at`
- Category values: `facebook`, `tute`, `video`, `youtube`
- RLS: public SELECT only for published rows; only the admin email `hasithadhananjaya141@gmail.com` can manage project rows.
- Storage policies: only that authenticated admin can insert/update/delete objects in `portfolio-images`; public read is enabled by the bucket.

The SQL policy hardening script discussed during setup must match these table and bucket names. If your current SQL used a different schema, stop and reconcile it before deployment. Do not disable RLS.

## 3. Update the GitHub repository
1. Extract this ZIP on your computer.
2. Open your existing `hd-editings-portfolio` GitHub repository.
3. Replace the existing `index.html` and `admin.html` with these versions.
4. Add `supabase-config.js` at the same root level as `index.html`.
5. Keep all three files at repository root (not inside an extra nested folder).
6. Commit the changes. Vercel should redeploy automatically.

## 4. Test
- Open `https://hd-editings-portfolio.vercel.app/admin.html`
- Sign in using the Supabase admin email and its password.
- Upload one small test image and publish it.
- Open the main website and confirm the project appears.
- Test admin sign-out and sign-in again.

## Security notes
- The browser uses only the Supabase Project URL and Publishable key.
- Never expose a Supabase Secret key, service_role key, database password, or user password.
- The frontend email check is only a user experience check; the actual security boundary is Supabase Auth + RLS policies.
- The website uses a public image bucket so portfolio visitors can see the images. Public visitors should not have upload/delete permission.
