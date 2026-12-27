# Flutter Auth Starter

A tiny Flutter app for learning **email + password login** with [Supabase](https://supabase.com).

## What you get
- Login, sign up, logout
- Auto-switches between Login and Home screens
- Secrets kept in a `.env` file (not committed)

## Project layout
```
lib/
  main.dart        # loads .env, starts Supabase, AuthGate (login or home)
  login_page.dart  # email/password form, login + sign up
  home_page.dart   # shown after login, has logout
.env.example       # template for secrets
run.sh / Makefile  # setup + run shortcuts
```

## Setup (5 minutes)
1. Install [Flutter](https://docs.flutter.dev/get-started/install).
2. Create a free project at [supabase.com](https://supabase.com).
3. In Supabase: **Project Settings -> API**, copy the *Project URL* and *anon public key*.
4. Copy the template and fill it in:
   ```bash
   cp .env.example .env
   ```
   ```
   SUPABASE_URL=https://xxxx.supabase.co
   SUPABASE_ANON_KEY=eyJ...
   ```
5. (Easier testing) In Supabase: **Authentication -> Providers -> Email**, turn off *Confirm email*.

## Run
```bash
./run.sh           # Linux desktop
./run.sh chrome    # web
./run.sh <device>  # any device from `flutter devices`
```
Or with make:
```bash
make          # list commands
make run      # setup + run on Linux
make web      # run in Chrome
make run DEVICE=<device>
```
Or manually: `flutter pub get && flutter run`.

## Create a user and log in
**Option 1 - in the app:** enter an email + password (min 6 characters), tap **Create account**, then tap **Login**.
If "Confirm email" is still on in Supabase, click the link in the confirmation email first.

**Option 2 - in Supabase:** Authentication -> Users -> **Add user** -> *Create new user*, tick **Auto Confirm User**, then log in with it.

Check it worked: the user appears in Supabase under Authentication -> Users. Logout is on the Home screen, and you stay logged in after restarting the app.

## Common errors
| Message | Meaning / fix |
|---|---|
| Please enter your email and password. | A field is empty. |
| Anonymous sign-ins are disabled | You sent empty credentials. Fill both fields (older app versions). |
| Invalid login credentials | Wrong email/password, or the user doesn't exist yet. Create it first. |
| Email not confirmed | Click the confirmation email link, or turn off *Confirm email*. |

## How it works
1. `main.dart` reads `.env` with `flutter_dotenv` and calls `Supabase.initialize`.
2. `AuthGate` listens to `onAuthStateChange`; no session -> `LoginPage`, session -> `HomePage`.
3. `LoginPage` calls `signInWithPassword` / `signUp`.
4. `HomePage` calls `signOut`.

## Notes
- Never commit `.env`. The anon key is safe for client apps, but never put the `service_role` key in the app.
- Next steps to learn: form validation, password reset, a state management package.
