# Cloud profiles and word suggestions

## Enable saved profiles

1. Create a Supabase project and open its SQL Editor.
2. Run [`supabase/schema.sql`](supabase/schema.sql). It creates the profile table and row-level security policies so each signed-in user can access only their own profile.
3. The project URL and **public publishable key** are now configured in `index.html`. If you replace the Supabase project, update both constants. Never put a `service_role` key in this site.
4. In Supabase **Authentication → URL Configuration**, set **Site URL** to `https://mikeyjacobs-arch.github.io/aliza-game/` and add that same URL under **Redirect URLs**. Account confirmation emails return to the page where signup began; this redirect must be allowed or Supabase may send users to its default `localhost` URL. Decide whether to require email confirmation; if enabled, users confirm their email before signing in.
5. Serve the site over HTTPS (or localhost while developing), open **Grown-Ups → Saved Profile**, then create an account or sign in. Settings, reading progress, and an in-progress game are synced to that account.

The first sign-in creates a profile from the current browser's saved game data. Signing in on another device loads that profile's settings and saved run. Changes sync automatically while signed in; an internet connection is required for cloud saves.

## Configure word suggestion email

In `index.html`, replace `WORD_SUBMISSION_EMAIL` with the inbox that should receive suggestions. In **Grown-Ups → Custom School Word Injector**, enter words and select **Email Word Suggestions**. The button opens the user's configured mail app with the words in a draft; it does not send mail in the background. Review emailed words and add approved words to the injector to feature them in a new run.
