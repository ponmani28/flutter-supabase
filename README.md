# Flutter + Supabase app

## CI

GitHub Actions runs on pushes to `main` and on pull requests. It resolves the
Flutter workspace dependencies, analyzes all workspace packages, runs the
mobile app tests, and builds an Android debug APK.

## Android QA delivery

Pushing a tag like `v1.2.3` starts the Android QA Release workflow. Before
tagging, add these repository **Actions variables** under **Settings →
Secrets and variables → Actions → Variables**:

- `SUPABASE_URL`: the Supabase project URL.
- `SUPABASE_ANON_KEY`: the project's publishable/anon client key. Never put a
  `service_role` key in a mobile app or a GitHub Actions variable.

When the workflow completes, download the `supabase-app-v1.2.3` artifact from
the workflow run's **Artifacts** section. Artifacts are retained for 30 days.

For example:

```sh
git tag v1.2.3
git push origin v1.2.3
```

This is a QA delivery, not a Play Store deployment: the Android project
currently signs release builds with its debug signing config. Before publishing
to a store, configure a private upload keystore and GitHub Actions secrets,
replace the debug signing config, and review the application ID and versioning.
Do not commit the keystore or its passwords.

The workflows do not apply Supabase migrations to a hosted project. Decide on a
development/production migration process and add a separately approved deploy
job with the appropriate Supabase credentials before automating database
changes.

## Run checks locally

From the repository root:

```sh
flutter pub get
dart analyze
```

From `apps/mobile_app`:

```sh
flutter test
flutter build apk --debug
```
