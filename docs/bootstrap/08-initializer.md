# 08 — Initializer

## Purpose

Set **host_key**, secrets, local mail, and (when the client is Command Tower frontend on web) cookies. The generated file documents every class_composer option; do not uncomment the world.

## Prerequisites

- [`07-execution-bases.md`](07-execution-bases.md)
- Secrets from [`04-secrets-and-env.md`](04-secrets-and-env.md) already in Compose

## Files the host edits

`config/initializers/command_tower.rb` (created by install)

In-engine dummy for **shape**: [`../../rails_app/config/initializers/command_tower.rb`](../../rails_app/config/initializers/command_tower.rb). Copy **intent** (host_key, secrets, later RBAC/gates), not the dummy’s engine-dev values as a product identity.

## Procedure

### `host_key` (required)

Server-bound host/product identity for CT-generic user-scoped state (experience states). **Not** client-supplied.

```ruby
CommandTower.configure do |config|
  config.application.host_key = "your_product"
end
```

Blank `host_key` → Me experience-state routes return **503**.

The dummy sets `config.application.host_key = "command_tower"`. A product host uses its **own** key.

### Experience-state keys

Register every experience-state key the product completes, **before** the first deploy (or gem bump) that serves `POST /me/experience-states/complete`. An unregistered key is refused with `422`. CommandTower seeds none.

```ruby
CommandTower.configure do |config|
  config.registry.experience_states.register "welcome", scope_types: %w[account]
end
```

A key is a non-blank string of at most 128 characters; a duplicate raises. With `host_key` set and nothing registered, boot raises in the test environment and logs an error in development and production. Optional composers: `config.registry.experience_states.max_rows_per_user` (default 250) and `complete_rate` (default `{ limit: 30, window: 60 }`). Contract: [API reference](../api_reference.md#experience-states).

### Secrets

Prefer ENV already injected by Compose:

```ruby
config.jwt.hmac_secret = ENV.fetch("SECRET_KEY_BASE")
config.signup_session.jwt_secret = ENV.fetch("SIGNUP_SESSION_JWT_SECRET")
config.password_recovery_session.jwt_secret = ENV.fetch("PASSWORD_RECOVERY_SESSION_JWT_SECRET")
```

Boot guard: outside development/test (`Rails.env.local?`), the app raises `CommandTower::Errors::InsecureJwtSecretError` at `after_initialize` when `config.jwt.hmac_secret` is blank or the published default. Set a private secret. As a temporary escape hatch only, set `config.jwt.allow_insecure_default_secret = true` (or ENV `COMMAND_TOWER_ALLOW_INSECURE_JWT_SECRET=true`).

Password and email policy: `config.login.plain_text.password_length_min` / `password_length_max` (defaults 8 / 64) and `email_length_min` / `email_length_max` (defaults 3 / 254) are **inclusive**; a value of 8 accepts 8 characters. Earlier releases treated them as exclusive and served `min + 1` / `max - 1`. Passwords are also checked against a bundled top-100k common-password list; `config.login.plain_text.password_blocklist_paths` replaces it (`.gz` files are gunzipped). Clients read the result from `GET /auth/identity-policy`.

Auth mail delivery: `config.login.mail_delivery = :later` (default) sends password-reset and email-verification mail from ActiveJob so requests never wait on mail; hosts need a working ActiveJob queue adapter. `:inline` performs the job in the request (useful for tests and hosts without a worker).

Self-service username: `config.username.self_service` (default `false`) lets a user set their own username through `PATCH /me/username`; `config.username.self_change` (default `false`) also lets a user who already has one change it; `config.username.prompt` (`after_signup` default, or `off`) tells clients whether to show the post-signup step. All three are served by `GET /auth/identity-policy`, and `self_service` / `self_change` drive the `editUsername` capability on `GET /me`. Grant `me_username` and `me_username_availability` to the roles that may use it ([09 RBAC](09-rbac.md)). Contract: [API reference](../api_reference.md#patch-meusername).

Rate limits: `config.login.rate_limits.*` ships with safe defaults (soft per-account lockout, per-IP ceilings, verification send caps); set a value to `0` to disable one bucket. Hosts behind a load balancer must configure `trusted_proxies` or all clients share one IP bucket. `config.login.plain_text.lockable` is a deprecated no-op. Settings and defaults: [Authentication](../authentication.md#rate-limits-and-soft-lockout).

Existing deployments: run `command_tower:user_secrets:clear_plaintext` once after migrating to digest and blank legacy plaintext secrets.

Exact setter names are in the generated initializer comments and [`../initializing.md`](../initializing.md). Match those names; do not invent parallel keys.

### Cookies / CSRF (required for Command Tower frontend on web)

Command Tower frontend `defaultSessionStrategy()` is **cookie + CSRF on web** and Bearer on native. If this API will serve that web client, enable cookies **now**. Curl-only smoke in [`12-smoke-check.md`](12-smoke-check.md) can still send `Authorization: Bearer`.

Contract and defaults: [`../cookie_authentication_guide.md`](../cookie_authentication_guide.md). Local HTTP Compose:

```ruby
config.jwt.cookie.enabled = true
config.jwt.cookie.secure = false
config.jwt.cookie.same_site = :lax
config.jwt.cookie.csrf.enabled = true
```

Do not set `secure = true` on `http://localhost`. Leave `domain` nil (host-only). Defaults are `ct_jwt` and `ct_csrf`. Full field table stays in the cookie guide.

A browser stores those cookies by hostname. The port is not part of the key, so two web apps on `localhost` share one `ct_jwt` and one `ct_csrf`. Logout expires both cookies. A second product on the same hostname sets both names, and that host’s frontend `session.csrfCookieName` matches the CSRF name. The header stays `X-CSRF-Token`. A host that runs alone leaves the defaults.

```ruby
config.jwt.cookie.name = "other_jwt"
config.jwt.cookie.csrf.cookie_name = "other_csrf"
```

If the only client is Bearer (`curl`, native-only), leave cookies disabled.

### Email / SMTP

Step 02 already set `:file` delivery in `development.rb`. In the initializer, set the public app URL used in mail links (frontend origin, not the API port):

```ruby
config.application.url = "http://localhost:8081"
```

`8081` is one product’s Expo port. Use the port this host’s web app actually publishes, and put that same origin in `CORS_ALLOWED_ORIGINS` (step 01). Production SMTP is out of this manual’s deployment scope. To choose the sender of the host's email, see [Email sender](../messaging_integration_guide.md#email-sender).

### Home Notices (optional)

Off by default. Authoring and boot checks: [`../home_notices.md`](../home_notices.md).

| Option | Default | Meaning |
|---|---|---|
| `config.home_notices.enabled` | `false` | Loads the catalog and checks it at boot |
| `config.home_notices.notices` | `[]` | Class names (Strings) of `Campaign` and `Delivery` subclasses |
| `config.home_notices.global_cooldown` | `8.hours` | Minimum time between blocking notices per user; at least 1 hour |
| `config.home_notices.blocking_daily_cap` | `2` | Blocking notices started per user per day |
| `config.home_notices.max_open_deliveries` | `20` | Open Delivery notices per user |
| `config.home_notices.rate_limit_per_minute` | `30` | `GET /me/home-notices` requests per user per minute |
| `config.home_notices.mutation_rate_limit_per_minute` | `120` | Shared bucket for impression, acknowledge and dismiss requests |
| `config.home_notices.update_app_campaign` | `true` | Whether the built-in `ct.update_app` campaign is active |

### What not to do

- Do not duplicate CommandTower default hashes “for completeness”
- Do not set `FORCE=1` and regenerate after customizing
- Do not fork engine internals because a comment looked optional

RBAC default role and feature gates are steps 09–10.

## Stop

`host_key` is a real product string. JWT and session secrets resolve from ENV. Cookie + CSRF are on if a CT frontend web client will call this API. Next: [`09-rbac.md`](09-rbac.md).
