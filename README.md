# Ceylon Mart

Point-of-sale / inventory management desktop application built with Java (Swing) and MySQL.

## Screenshots

| Sign in | Admin dashboard |
| --- | --- |
| ![Sign in](docs/screenshots/login.png) | ![Admin dashboard](docs/screenshots/admin-dashboard.png) |

| Product & Stock management | Customer registration |
| --- | --- |
| ![Product & Stock](docs/screenshots/product-stock.png) | ![Customer registration](docs/screenshots/customer-registration.png) |

## Setup

1. **Create the database** using the sanitized schema and demo data:

   ```bash
   mysql -u root -p < database/ceylon_mart.sql
   ```

   Demo admin login: `admin@example.com` / `DemoPass123` (change it after first login).

2. **Configuration (`.env`)** — credentials are never stored in the repository. Copy
   `.env.example` to `.env` in the project root and fill in the values; the application loads
   `.env` automatically via `util.Env` (real OS environment variables still override `.env`).
   `.env` is ignored by git and must never be committed.

   | Variable           | Purpose                                              |
   |--------------------|------------------------------------------------------|
   | `DB_HOST`          | MySQL host                                           |
   | `DB_PORT`          | MySQL port                                           |
   | `DB_NAME`          | Database name                                        |
   | `DB_USERNAME`      | MySQL username                                       |
   | `DB_PASSWORD`      | MySQL password                                       |
   | `MYSQLDUMP_PATH`   | Path to `mysqldump.exe` (used for backup/restore)    |
   | `SMTP_EMAIL`       | Sender email address                                 |
   | `SMTP_APP_PASSWORD`| App-specific password for the sender email           |
   | `SMTP_HOST`        | Default `smtp.gmail.com`                             |
   | `SMTP_PORT`        | Default `465`                                        |

   When all of `DB_USERNAME`, `DB_PASSWORD`, `DB_NAME`, `DB_HOST` and `DB_PORT` are available
   (from `.env` or real environment variables), they are used directly. Alternatively, running
   `model.GenerateSerFile` with `DB_USERNAME` and `DB_PASSWORD` set writes a local `dbinfor.ser`,
   which is used as a fallback when the DB variables are missing.

   Use an app-specific password for SMTP, never your main account password.

## Never commit

- `.env` and `.env.local` (local credentials)
- `*.sql` database dumps of real data
- `build/`, `dist/` build output
- `nbproject/private/` IDE/local machine settings

`.gitignore` excludes these; only `database/ceylon_mart.sql` (schema + synthetic demo data) is tracked.
