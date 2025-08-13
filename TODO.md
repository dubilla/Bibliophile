# TODO

## High priority
- [ ] Fix Ruby version consistency
  - Set `.ruby-version` to `2.7.6` (currently empty)
  - Update Dockerfile `ARG RUBY_VERSION` from `2.7.3` to `2.7.6` to match `Gemfile`
- [ ] Correct Rails model/controller naming to follow conventions
  - Rename `class Books < ApplicationRecord` to `class Book < ApplicationRecord` in `app/models/book.rb`
  - Update `BooksController#index` to use `Book.all`
  - Ensure the join model and associations reference `Book` correctly
- [ ] Add model associations and validations
  - In `User`: `has_many :books_users`, `has_many :books, through: :books_users`
  - In `Book`: `has_many :books_users`, `has_many :users, through: :books_users`
  - Add presence validations for `author`, and sensible constraints for `number_of_pages`
- [ ] Resolve dev server port conflict
  - Rails defaults to `3000`; Next.js dev also defaults to `3000`
  - Update frontend dev to `3001` (e.g., `npm run dev -- -p 3001`) and/or adjust `Procfile`
- [ ] Implement Books API and reading status endpoints
  - CRUD for books: `index`, `show`, `create`, `update`, `destroy`
  - Endpoints to manage a user's reading list via `books_users` with `reading_status` transitions
  - Add request specs
- [ ] Configure CORS to allow the Next.js frontend to call the Rails API
  - Add `rack-cors` and configure allowed origins (dev and prod)

## Medium priority
- [ ] Integrate OpenLibrary gem usage
  - Search and import book metadata by ISBN/title/author
  - Store `external_id` and hydrate missing fields
- [ ] Authentication flow
  - Expose JSON endpoints for Devise (sign up/in/out) or introduce token/session auth for API
  - Consider `devise-jwt` for stateless APIs
- [ ] Frontend application
  - Replace the Next.js template with pages to:
    - Browse/search books (OpenLibrary)
    - Manage personal library and reading status
    - User auth screens
  - Add API client with error handling and loading states
- [ ] Database improvements
  - Add NOT NULL constraints where appropriate (e.g., `books.title`)
  - Add indexes: `books.external_id`, `books_users (book_id, user_id)`, `books_users.reading_status`
- [ ] Seeds and sample data for development
  - Seed a few users and books; demo reading lists
- [ ] Root route and simple home page
  - Set `root 'home#index'` and provide basic health page or redirect to frontend

## Low priority
- [ ] CI/CD
  - Add GitHub Actions for lint/test/build (Rails and Next.js)
  - Run migrations automatically on deploy
- [ ] Docker & Compose
  - Add a multi-service `docker-compose.yml` (Rails API, Redis, Next.js frontend)
  - Update Dockerfile or a separate Dockerfile for frontend
- [ ] Production database
  - Switch to Postgres for production; update configs and Docker Compose
- [ ] Testing & quality
  - Add system/request tests for Rails; component and e2e tests for Next.js
  - Introduce RuboCop, StandardRB, ESLint, Prettier
- [ ] Performance & observability
  - Add pagination to list endpoints
  - Add logging/monitoring (e.g., Lograge, Skylight/OpenTelemetry)
- [ ] Security
  - Parameter whitelisting/strong params for books
  - Ensure Devise configs (password complexity, lockable, confirmable if needed)
  - Review session/cookie settings
- [ ] Documentation
  - Expand API docs (schemas, examples)
  - Add architectural decision records (ADRs)
  - Create a `CONTRIBUTING.md` and `CODE_OF_CONDUCT.md`

## Known issues
- Books controller references `Books.all` but the model file defines `class Books`; this should be singular `Book` everywhere per Rails conventions
- `.ruby-version` is empty and Dockerfile Ruby version mismatches the `Gemfile` declared version
- Procfile runs both Rails and Next.js without resolving the default port collision