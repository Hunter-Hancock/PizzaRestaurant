# Pizza Restaurant

A full-stack restaurant ordering application built with Go, HTMX, server-rendered templates, and SQL Server.

![Restaurant category page running locally](docs/images/home-page.png)

## Overview

This database-systems project models a restaurant storefront from account creation through checkout. It combines a normalized SQL Server schema with a layered Go application, cookie-backed sessions, HTML-over-the-wire interactions, and reproducible Docker startup.

## Features

- Account registration, login, and logout
- Menu browsing by category and subcategory
- Session-backed cart with quantity and total updates
- Simulated checkout and order history
- Versioned schema and seed migrations
- Responsive server-rendered UI using templ, HTMX, and Tailwind CSS

## Architecture

```mermaid
flowchart LR
    B[Browser] <-->|HTML and HTMX| R[Chi router]
    R --> M[Authentication middleware]
    R --> H[HTTP handlers]
    H --> S[Domain stores]
    S --> D[(SQL Server)]
    G[Goose migrations] --> D
```

The `app` package wires dependencies, `routes` defines HTTP endpoints, `handler` owns request behavior, and `db` contains store implementations. Interfaces between handlers and stores allow the data layer to be substituted in focused tests.

## Technology

- Go 1.22, Chi, and Gorilla Sessions
- SQL Server 2022 and Goose migrations
- templ, HTMX, Tailwind CSS, and embedded static assets
- Docker and Docker Compose

## My contribution

I designed and implemented this course project independently, including the relational schema, migrations, Go backend, session/authentication workflow, cart and ordering logic, and server-rendered frontend. The repository commit history attributes all commits to Hunter Hancock.

## Quick start with Docker

Prerequisites: Docker Desktop with Linux containers enabled.

```powershell
Copy-Item .env.example .env
```

Edit `.env` and replace both placeholder secrets. SQL Server requires a strong `DBPASS`; `SESSION_KEY` must contain at least 32 characters.

```powershell
templ generate
docker compose up --build
```

Open [http://localhost:3000](http://localhost:3000). On first startup, the application waits for SQL Server and applies all migrations automatically.

Stop the stack without deleting its database volume:

```powershell
docker compose down
```

## Local development

For a host-run Go process, set `DBHOST=localhost` in `.env` while the SQL Server container is running.

```powershell
templ generate
npx tailwindcss -i ./view/css/app.css -o ./view/assets/css/styles.css
go run ./cmd
```

## Build and test

Generated templ files are intentionally ignored, so generate them before compiling or testing.

```powershell
templ generate
go test ./...
go build ./cmd
go build ./cmd/migrate
```

## Environment variables

| Variable | Purpose |
| --- | --- |
| `DBHOST` | SQL Server host (`db` in Compose, `localhost` from Windows) |
| `DBTYPE` | Go SQL driver name (`sqlserver`) |
| `DBNAME` | Database name |
| `DBUSER` | Database user |
| `DBPASS` | Strong SQL Server password |
| `SESSION_KEY` | Private cookie-signing key with at least 32 characters |

`.env` is ignored and must never be committed.

## Design decisions

- Interfaces isolate handlers from SQL-backed stores.
- Server-rendered templ components keep client JavaScript small.
- Goose records schema changes and sample-data setup in source control.
- Startup fails clearly when the database or session configuration is invalid.

## Known limitations

- Checkout is simulated; the project does not contact a payment provider.
- Seed data is fictional and intended only for local demonstration.
- The application has no production deployment or CI workflow.
- Automated coverage currently verifies compilation but does not exercise a live SQL Server integration path.

## License

No license has been declared. All rights are reserved unless a license is added later.
