# Docker Setup Guide

This guide explains how to start the PayLink Spring Boot application and SQL Server database with Docker Compose.

## 1. Prerequisites

Install and open Docker Desktop. Wait until the Docker engine is running.

The project uses:

- Java 21
- Spring Boot 4.2.0
- Maven
- SQL Server 2022
- Docker and Docker Compose

Verify Docker is available:

```bash
docker --version
docker compose version
```

Run the commands below from the project root (the directory containing `pom.xml` and `docker-compose.yml`).

## 2. Apple Silicon Macs

The SQL Server 2022 Linux image is configured with `platform: linux/amd64` so it can run on Apple Silicon Macs through Docker Desktop emulation. Performance may be slower than on a native AMD64 machine.

## 3. Configure the environment

Create your local environment file:

```bash
cp .env.example .env
```

Open `.env` and replace the placeholder `MSSQL_SA_PASSWORD` with a strong password that satisfies SQL Server's password policy (at least eight characters, including characters from at least three of these groups: uppercase letters, lowercase letters, numbers, and symbols).

The same value is used by the SQL Server container and the application. The Compose file passes it to the app as `DB_PASSWORD`; you do not need to create the database connection settings manually.

**Never commit the real `.env` file or credentials.** The `.env` file is ignored by Git.

## 4. Start the application and database

From the project root, run:

```bash
docker compose up --build -d
```

Compose starts the services in this order:

1. `sqlserver` starts and must pass its health check.
2. `db-init` waits until SQL Server accepts authenticated connections, then creates `PayLinkDB` only if it does not already exist.
3. `app` starts after the database initialization service completes successfully.

The database initialization uses the `sqlcmd` utility included in the SQL Server 2022 container image. It does not recreate an existing database.

## 5. Verify the setup

Check the service status:

```bash
docker compose ps
```

Check application logs:

```bash
docker compose logs -f app
```

Check SQL Server or database initialization logs if needed:

```bash
docker compose logs sqlserver
docker compose logs db-init
```

Open the application health endpoint:

```text
http://localhost:8080/actuator/health
```

A successful response should report:

```json
{
  "status": "UP"
}
```

## 6. Common Docker commands

| Task | Command |
|---|---|
| Build and start services | `docker compose up --build -d` |
| Start services | `docker compose up -d` |
| Check service status | `docker compose ps` |
| Follow application logs | `docker compose logs -f app` |
| View database initialization logs | `docker compose logs db-init` |
| Stop services | `docker compose stop` |
| Stop and remove containers/network | `docker compose down` |

**Data warning:** Do not use `docker compose down -v` unless you intentionally want to delete the named SQL Server volume and all database data stored in it.

## 7. Files involved

- `Dockerfile`: builds the Spring Boot JAR and defines the runtime image.
- `.dockerignore`: excludes unnecessary files and local secrets from the Docker build context.
- `docker-compose.yml`: defines SQL Server, database initialization, and application services.
- `.env.example`: documents the required environment variable.
- `.env`: local-only credentials; do not commit this file.
- `src/main/resources/application.properties`: configures the Spring Boot database connection.

## 8. Fresh-clone instructions

A teammate can start the project without manually creating the database:

1. Clone the repository and enter the project directory.
2. Run `cp .env.example .env`.
3. Set a strong local value for `MSSQL_SA_PASSWORD` in `.env`.
4. Run `docker compose up --build -d`.
5. Verify `http://localhost:8080/actuator/health` reports `{"status":"UP"}`.

The first build may take several minutes while Docker downloads the SQL Server image and builds the Java application.
