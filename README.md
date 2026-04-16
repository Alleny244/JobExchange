# Job Exchange

This project was created **to learn Ruby on Rails**. It is a small job-board style app used to practice authentication, authorization, associations, routing, Tailwind CSS, and common Rails patterns—not production infrastructure.

## What it includes (learning topics)

- **Rails 8** with **Devise** (sign up, sign in, roles: recruiter vs applier)
- **Pundit** for permissions (recruiters manage their jobs; appliers browse and apply)
- **Active Record** associations (`User`, `Job`, `JobApplication`)
- **Tailwind CSS** (via `tailwindcss-rails`) for UI
- SQLite for the database

## Requirements

- Ruby (see `.ruby-version` if present, or your `Gemfile` / local setup)
- Bundler

## Setup

```bash
bundle install
bin/rails db:prepare
```

Run the app (includes Tailwind watch if you use Foreman):

```bash
bin/dev
```

Or run Rails and Tailwind separately:

```bash
bin/rails server
bin/rails tailwindcss:watch
```

Then open `http://localhost:3000` (or the port your server prints).

## Tests

```bash
bin/rails test
```

## Note

This README is intentionally short. The goal is learning Rails by building features, not shipping a full product specification.
