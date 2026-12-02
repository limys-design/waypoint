# Waypoint

A college application tracker for students: activities, honors, essays, and the competitions and projects you plan to do. Students can sign in to save their tracker and open it from any browser.

The site is one `index.html` file with no build step. Sign-in and storage are handled by [Supabase](https://supabase.com), which has a free tier.

## 1. Put the site on GitHub Pages

1. Create a new **public** repository on GitHub, for example `waypoint`.
2. Click **Add file → Upload files**, add `index.html`, `README.md` and `supabase-setup.sql`, then click **Commit changes**.
3. Go to **Settings → Pages**. Under **Build and deployment**, set **Source** to *Deploy from a branch*, choose `main` and `/ (root)`, and click **Save**.
4. After about a minute the site is live at `https://<your-username>.github.io/waypoint/`.

The site works at this point, but without sign-in: entries stay in each browser. Do steps 2 to 4 to turn on sign-in.

## 2. Create the Supabase project

1. Sign up at supabase.com and click **New project**. Pick any name, set a database password, and choose a region near you (for Korea, *Northeast Asia (Seoul)*).
2. When it finishes, open **SQL Editor → New query**, paste the whole of `supabase-setup.sql`, and click **Run**. This creates the table and the rules that keep each student's data private.

## 3. Connect the site to Supabase

1. In Supabase, open **Project Settings → API** (or **Connect**). Copy:
   - the **Project URL** (looks like `https://abcd1234.supabase.co`)
   - the **anon public** key, or the **publishable** key (starts with `sb_publishable_`)
2. On GitHub, open `index.html`, click the pencil icon to edit, and find this near the bottom:

   ```js
   window.WAYPOINT_CONFIG={
     supabaseUrl:'',
     supabaseKey:''
   };
   ```

   Paste the two values between the quotes and commit.

The anon/publishable key is designed to be public. Your data stays protected by the Row Level Security rules from step 2. **Never** paste the `service_role` or `secret` key into the site.

## 4. Point sign-up emails at your site

In Supabase, open **Authentication → URL Configuration**:

- Set **Site URL** to your GitHub Pages address, e.g. `https://<your-username>.github.io/waypoint/`
- Add the same address under **Redirect URLs**.

This makes the confirmation and password-reset links in emails open your site.

Supabase asks new users to confirm their email by default. To turn that off while testing, go to **Authentication → Sign In / Providers → Email** and switch off *Confirm email*. Supabase's built-in email sender has a low hourly limit. If many students will sign up, connect your own email provider under **Authentication → Emails → SMTP Settings**.

## How saving works

- **Signed out:** entries save in that browser only.
- **Signed in:** entries save to the student's account and load in any browser where they sign in. Entries made while signed out move into the account at the first sign-in.
- Switching back to a tab reloads the latest data, so edits made on another device show up.
- **Export backup** and **Import backup** at the bottom of the page work in both modes.

## Notes

- Activity and honor fields follow the Common App format: 10 activities, 5 honors, and character limits of 50, 100 and 150.
- Competition timings in the Explore list are typical windows. Confirm each one on its official site.
