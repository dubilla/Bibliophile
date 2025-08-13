# Bibliophile

Bibliophile is a simple, work-in-progress personal library and reading tracker. It lets you catalog books, track reading status (queued, reading, finished), and is intended to integrate with OpenLibrary for metadata.

This repo is a Rails API with a Next.js frontend living in the `frontend/` directory.

## Architecture
- Rails 7 API backend (Devise for auth, SQLite in dev)
- Next.js 14 + Tailwind CSS frontend (`frontend/`)
- Redis optional (prepared for Action Cable)

## Tech stack
- Ruby 2.7.6
- Rails 7.1.x
- Node 18+ / npm
- Next.js 14, React 18, Tailwind CSS 3
- SQLite (dev) — consider Postgres for prod

## Project structure
- `app/`, `config/`, `db/`: Rails API
- `frontend/`: Next.js app
- `Procfile`: processes for Rails and frontend (dev convenience)
- `Dockerfile`: container image for Rails app (backend only)

## Getting started
### Prerequisites
- Ruby 2.7.6 and Bundler
- Node 18+ and npm
- SQLite3
- Redis (optional; not required to start the app)

### Backend (Rails)
```bash
bundle install
bin/rails db:create db:migrate
bin/rails s # starts on http://localhost:3000
```

### Frontend (Next.js)
```bash
cd frontend
npm install
npm run dev -- -p 3001 # starts on http://localhost:3001
```

Note: Rails and Next.js both default to port 3000. Run the frontend on 3001 in development to avoid conflicts.

## API overview (WIP)
- `GET /books` — List books as JSON
  - Book fields: `title`, `author`, `number_of_pages`, `external_id`, timestamps
- Reading status is modeled via a join table `books_users` with `reading_status` (queued|reading|finished). Endpoints for creating/updating reading lists are planned.

## Environment
- Devise is installed for authentication. API auth endpoints and frontend flows are pending.
- If adding CORS, configure allowed origins for the frontend (e.g., http://localhost:3001).

## Docker
The provided `Dockerfile` builds and runs the Rails backend only.

Build and run:
```bash
docker build -t bibliophile-backend .
docker run --rm -p 3000:3000 bibliophile-backend
```

For a full-stack Docker dev setup, add a `docker-compose.yml` to orchestrate Rails, Redis, and the Next.js frontend (see TODO).

## Development notes
- Ruby version: ensure your local Ruby is 2.7.6 to match the `Gemfile`
- The Rails model/controller naming currently needs cleanup (see TODO)
- Consider adding `rack-cors` and API authentication before exposing endpoints publicly

## Testing
Rails tests (if present):
```bash
bin/rails test
```

## Contributing
- Open issues for discussion
- Create feature branches and submit PRs

## License
MIT (add a `LICENSE` file)
