# Ways We Mage

Ways We Mage is a Rails application for publishing *Ways We Enjoy Magic Cards*, sharing and curating Magic lists, and browsing a lightweight card catalog. A purchased book grants the buyer access to the online edition and a limited number of gift invitations.

The card catalog deliberately models the information needed by this application—not a full Scryfall clone. It supports printings, sets, formats, shared card concepts, Oracle text, and a many-parent function taxonomy for browsing cards by what they do.

## Stack

- Ruby 4.0.10 and Rails 8.1
- PostgreSQL
- Sprockets/Sass, CoffeeScript, Turbolinks, and jQuery
- Devise for authentication and CanCanCan for authorization
- Stripe’s legacy Checkout/Charges integration for book purchases
- PostShiba for transactional mail
- Active Storage with Railway S3-compatible object storage in production
- Solid Queue worker process for queued mail and publishing work

## Local setup

Install the pinned Ruby with [mise](https://mise.jdx.dev/):

```sh
mise install
bundle install
```

Create the local PostgreSQL databases and load the schema:

```sh
createdb magicbook_dev_24
createdb magicbook_test
bundle exec rails db:prepare
```

Start the web process:

```sh
bin/rails server -p 3001
```

Then open <http://localhost:3001>.

### Publishing-editor sandbox

Sign in as a scribe, then use the isolated **Editor Sandbox** rather than a
real book while changing editor code. It contains enough ordered content to
exercise adding, editing, removing, promoting, and delaying paragraphs and
citations:

```sh
bundle exec rails editor:reset_sandbox
```

Open the path printed by the task (normally
`/books/2-Editor-Sandbox/edit`). Re-running the task discards only that
sandbox book's table-of-contents entries and recreates the test fixture.

For a realistic local author account and a skydiving sample book, run:

```sh
bundle exec rails editor:seed_skydiving
```

Then sign in at `/scribes/sign_in` with `skydiving@example.com` and password
`skydiving`. The task resets only the skydiving demo book's table of contents;
it runs in development only.

The `Procfile` also defines the production web process and a Solid Queue worker.
To process locally queued mail or publishing work, run the worker in a second terminal:

```sh
bin/jobs
```

## Configuration

Development uses the local PostgreSQL database configured in `config/database.yml`. Production reads `DATABASE_URL`.

Local environment variables are loaded from the ignored `.env` file with `dotenv-rails`. Copy `.env.example` if you need a fresh local setup, then add only Stripe **test-mode** keys if you want to exercise payments locally. See [email setup](docs/email.md) for optional PostShiba delivery. Railway remains the source of truth for production variables.

Set secrets through your environment or Railway variables; never commit them. The production application uses these variables:

| Variable | Purpose |
| --- | --- |
| `DATABASE_URL` | Production PostgreSQL connection URL. |
| `RAILS_ENV` | Set to `production` in production. |
| `RAILS_SERVE_STATIC_FILES` | Enable when the Rails service serves compiled assets. |
| `SECRET_KEY_BASE` | Rails session and message verifier secret. |
| `DEFAULT_BOOK_IDS` | UUID of the featured/default book. |
| `STRIPE_PUBLISHABLE_KEY` | Browser-facing Stripe key. |
| `STRIPE_SECRET_KEY` | Server-side Stripe API key. |
| `POSTSHIBA_API_KEY` | PostShiba Send only key for this app and environment. |
| `POSTSHIBA_CLUSTER_ID` | Optional transactional cluster ID. |
| `MAILER_TEST_RECIPIENT` | Required recipient override for PostShiba outside production. |
| `APP_HOST` | Host for HTTPS email links. |
| `DELIVERY_EMAIL` | Sender on the verified PostShiba domain. |
| `CUSTOMER_SUPPORT_EMAIL_ADDRESS` | Contact address shown in the application. |
| `FACEBOOK_APP_ID` | Facebook login/share integration. |
| `RAILWAY_S3_ACCESS_KEY_ID` | Railway object-storage access key. |
| `RAILWAY_S3_SECRET_ACCESS_KEY` | Railway object-storage secret key. |
| `RAILWAY_S3_REGION` | Railway object-storage region. |
| `RAILWAY_S3_BUCKET` | Bucket used by Active Storage. |
| `RAILWAY_S3_ENDPOINT` | Railway S3-compatible endpoint. |

## Tests and checks

Run focused tests while working on a subsystem:

```sh
bundle exec rspec spec/services/card_catalog/scryfall_bulk_ingest_spec.rb
bundle exec rspec spec/services/card_catalog/standard_environment_seeder_spec.rb
```

Run the whole suite with:

```sh
bundle exec rspec
```

The test database needs PostgreSQL and the extensions recorded in `db/schema.rb`.

Compile assets before a production deploy when validating CSS or JavaScript changes:

```sh
bundle exec rails assets:precompile
```

## Production deployment

The production service runs on Railway with PostgreSQL and Railway object storage. Before deploying, ensure the production variables above exist, especially Stripe, PostShiba, Active Storage, `DATABASE_URL`, and `RAILS_SERVE_STATIC_FILES`.

Deploy from this directory with the Railway CLI:

```sh
railway up --detach
railway deployment list --json
```

Do not treat a queued build as a successful release. Confirm the newest deployment reaches `SUCCESS`, then run the production database migration and any explicitly intended data task. Catalog import and Standard seeding mutate production data, so run them deliberately and separately from a normal code deploy.

## Useful URLs

- `/books` — books and purchased access
- `/lists` — community lists
- `/card_sets` — set browser
- `/card_functions` — function taxonomy browser
- `/cards/:id` — a printing and the lists that include it

Transactional mail setup and development capture: [Configure transactional email](docs/email.md).

Google account entry points and reusable button: [Google sign-in](docs/google-sign-in.md).

## Architecture and roadmap in Linear

- [Ways We Mage · The book, the catalog and the next reader](https://linear.app/magicbook/document/ways-we-mage-the-book-the-catalog-and-the-next-reader-e4a5e46fa0a0)
