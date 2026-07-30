# Studioroulette — setup

Five files, no build step. Open `index.html` directly, or drop the whole folder on any static host (Netlify, Vercel, GitHub Pages, Cloudflare Pages).

## 1. Create a Supabase project
[supabase.com](https://supabase.com) → New project. Free tier is enough for this.

## 2. Get your API keys
Project Settings → API. Copy the **Project URL** and the **anon public** key into `supabase-config.js`:

```js
const SUPABASE_URL = "https://your-project-ref.supabase.co";
const SUPABASE_ANON_KEY = "your-anon-public-key";
```

## 3. Create the database table
SQL Editor → paste the contents of `schema.sql` → Run. This creates the `profiles` table, locks it down with row-level security, and auto-creates a profile row for every new signup.

## 4. Email verification uses a magic link
`auth.html` sends a sign-in link by email — this is Supabase's default template, so **no template editing and no custom SMTP required** to get up and running. Supabase's built-in email sender handles it (rate-limited to a handful of emails per hour, fine for testing).

- Clicking the link in the email signs the person in and drops them straight on `profile.html`.
- One thing to check: Authentication → URL Configuration → **Redirect URLs** needs to include wherever you're hosting the site (e.g. `https://yourdomain.com/profile.html`). Opening the files locally as `file://` won't work here — the link needs a real `http(s)` address to redirect to, so this step only works once the site is deployed somewhere (even a free host like Netlify or GitHub Pages is enough for testing).
- When you're ready for higher email volume or your own sender address, add custom SMTP (see below) — but it's no longer required just to get sign-in working.

## 5. Turn off "Confirm email" double-checking (optional but recommended)
Authentication → Providers → Email. Since this flow *is* the verification step, you generally don't need Supabase's separate "Confirm email" toggle on top of it — leave it as default unless you're also adding password-based signup later.

## 6. Set your Site URL
Authentication → URL Configuration → Site URL. Set this to wherever you deploy (e.g. `https://yourdomain.com`), so redirects behave correctly once this is live instead of opened as local files.

## Files
- `index.html` — landing page
- `auth.html` — email + 6-digit code sign in / sign up (same flow for both)
- `profile.html` — the logged-in user's own profile: bio, tags, rank meters, editable links list
- `style.css` — shared styling
- `supabase-config.js` — your project credentials (fill this in)
- `schema.sql` — database table + security policies

## What's stubbed for now
- Fame / Loop Rank / Skill Rank read straight from the `profiles` table and default to 0 — the actual scoring logic (from sessions, downloads, and peer reviews) isn't built yet, since it depends on the matching and loops features being built first.
- No avatar image upload yet — swap in Supabase Storage when ready.
- No matching/video call layer yet — that's the next real piece of work.
