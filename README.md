# QuickPoll

An LTI 1.3 polling tool for Canvas. Instructors create polls, students vote, results display in real-time. Built as a learning project to explore LTI 1.3 integration with Canvas.

## Tech Stack

- **Ruby** 3.3.8 / **Rails** 8.0.2
- **PostgreSQL** 16 (database)
- **Redis** (state/nonce storage for LTI security)
- **Vite** + **React** (frontend)
- **Tailwind CSS** (styling)
- **devenv** (local development environment via Nix)

---

## Development Setup

This project uses a **hybrid devenv + Docker approach**:

- **devenv** - fast local development with native PostgreSQL and Redis
- **Docker** - Canvas integration via inst-cli networking

### Prerequisites

| Tool        | Purpose            | Install                                                                 |
| ----------- | ------------------ | ----------------------------------------------------------------------- |
| Ruby 3.3.8  | Runtime            | [frum](https://github.com/TaKO8Ki/frum)                                 |
| Nix         | devenv dependency  | [nixos.org](https://nixos.org/download)                                 |
| devenv      | Dev environment    | `nix profile install --accept-flake-config github:cachix/devenv/latest` |
| Docker      | Canvas integration | [docker.com](https://www.docker.com)                                    |
| Node.js 20+ | JS tooling         | Via devenv                                                              |

---

## Mode 1: devenv (Day-to-day Development)

Use this for building features, running tests, and fast iteration.

### First-time setup

```bash
# 1. Clone and enter project
git clone <repo-url>
cd quickpoll

# 2. Add nixpkgs-ruby input (required for Ruby version management)
devenv inputs add nixpkgs-ruby github:bobvanderlinden/nixpkgs-ruby --follows nixpkgs

# 3. Enter devenv shell (downloads PostgreSQL + Redis on first run)
devenv shell

# 4. Install Ruby gems
bundle install

# 5. Install JS dependencies
npm install

# 6. Set up databases and run migrations
rails db:prepare
```

### Daily development

**Terminal 1** - Start PostgreSQL and Redis:

```bash
cd quickpoll
devenv up
```

**Terminal 2** - Start Rails and Vite:

```bash
cd quickpoll
devenv shell
rails s                # Rails server on http://localhost:3000
bin/vite dev           # Vite dev server (in a third terminal)
```

### Useful commands (inside devenv shell)

```bash
rails db:migrate          # Run pending migrations
rails db:rollback         # Rollback last migration
rails db:reset            # Drop, recreate, and migrate
rails console             # Rails REPL
rails routes | grep lti   # Check LTI routes
rspec                     # Run test suite
redis-cli ping            # Verify Redis is running (should return PONG)
```

---

## Mode 2: Docker (Canvas Integration Testing)

Use this when testing LTI launches from a local Canvas instance running via inst-cli.

> **Coming soon** - Docker Compose configuration will be added when we reach the Canvas integration phase.

---

## Environment Variables

devenv automatically sets these when you run `devenv shell`:

| Variable       | Value                                 | Purpose               |
| -------------- | ------------------------------------- | --------------------- |
| `DATABASE_URL` | `postgresql:///quickpoll_development` | PostgreSQL connection |
| `REDIS_HOST`   | `localhost`                           | Redis host            |
| `REDIS_PORT`   | `6379`                                | Redis port            |
| `RAILS_ENV`    | `development`                         | Rails environment     |

For production or Docker mode, set these in your environment or `.env` file.

---

## Database Schema

The schema models LTI 1.3 concepts directly:

```
LtiPlatform       - A Canvas instance (e.g. canvas.instructure.com)
  └─ LtiDeployment  - A school/institution's deployment
       └─ LtiRegistration  - Tool config (client_id + RSA key pair)
            ├─ Launch       - Each user session (from LTI launch)
            └─ Poll         - Instructor-created polls
                 └─ Vote    - Student responses (one per user per poll)
```

---

## LTI Endpoints (in progress)

| Endpoint                              | Method   | Purpose                             |
| ------------------------------------- | -------- | ----------------------------------- |
| `/lti/login/:registration_id`         | GET/POST | OIDC login initiation (Step 1)      |
| `/lti/launch/:registration_id`        | POST     | OIDC launch handler (Step 3)        |
| `/lti/configuration/:registration_id` | GET      | Tool configuration JSON for Canvas  |
| `/lti/jwks/:registration_id`          | GET      | Public key set for JWT verification |

---

## Running Tests

```bash
# Inside devenv shell
bundle exec rspec

# Run a specific file
bundle exec rspec spec/services/lti/jwt_verifier_spec.rb

# Run with documentation format
bundle exec rspec --format documentation
```

---

## Project Resources

- **Learning Guide**: `../Lets_Build_An_LTI_Tool.md`
- **Progress Tracker**: `../QuickPoll_TODO.md`
- **LTI 1.3 Spec**: https://www.imsglobal.org/spec/lti/v1p3/
- **Canvas LTI Docs**: https://canvas.instructure.com/doc/api/file.lti_dev_key_config.html
