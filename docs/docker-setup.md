# Docker Setup Guide

This guide documents the local Docker setup for the PayLink Spring Boot application and SQL Server database on macOS.

## 1. Prerequisites

Install and open Docker Desktop for Mac. Wait until Docker Desktop reports that the engine is running.

The project uses:

- Java 21
- Spring Boot 3.x
- Maven
- SQL Server 2022
- Docker and Docker Compose

Verify Docker is available:

```bash
docker --version
docker compose version
```

Run commands from the project root (the directory containing `pom.xml` and `docker-compose.yml`).

## 2. Docker on Apple Silicon Macs

The SQL Server 2022 Linux container image is published for AMD64, while Apple Silicon Macs use ARM64.

The SQL Server service therefore specifies AMD64 emulation in `docker-compose.yml`:

```yaml
services:
  sqlserver:
    platform: linux/amd64
    image: mcr.microsoft.com/mssql/server:2022-latest
```

Keep the `platform` property under the `sqlserver` service, at the same indentation level as `image`, `environment`, and `ports`.

Docker Desktop runs this image using emulation. Performance may be slower than a native ARM64 container.

## 3. Environment variables

Create a local file named `.env` in the project root. It stores the SQL Server administrator password and the connection settings used by Docker Compose and Spring Boot.

Example:

```dotenv
MSSQL_SA_PASSWORD=replace_with_a_strong_password
DB_URL=jdbc:sqlserver://sqlserver:1433;databaseName=PayLinkDB;encrypt=true;trustServerCertificate=true
DB_USERNAME=sa
DB_PASSWORD=replace_with_the_same_strong_password
```

Replace the example password with a strong password that satisfies SQL Server password requirements. The values of `MSSQL_SA_PASSWORD` and `DB_PASSWORD` must match because the application connects using the SQL Server `sa` account.

Also keep an `.env.example` file in the repository. It documents the required variable names without containing real credentials:

```dotenv
MSSQL_SA_PASSWORD=Your_Strong_Password_Here
DB_URL=jdbc:sqlserver://sqlserver:1433;databaseName=PayLinkDB;encrypt=true;trustServerCertificate=true
DB_USERNAME=sa
DB_PASSWORD=Your_Strong_Password_Here
```

**Never commit the real `.env` file or real credentials.** Ensure `.env` is listed in `.gitignore`.

## 4. Docker Compose configuration

The Compose file defines two services:

- `sqlserver`: SQL Server 2022, exposed locally on port `1433), with a named volume for persistent database data.
- `app`: the PayLink Spring Boot application, exposed locally on port `8080).

The application connects to SQL Server using the Compose service name `sqlserver`. Inside the Docker network, do not use `localhost` as the database hostname.

The application service should wait for the SQL Server service health check before starting. The health check confirms that the SQL Server port is accepting connections; it does not create the application database.

## 5. Start SQL Server

From the project root, run:

```bash
docker compose up -d sqlserver
```

Check the service status:

```bash
docker compose ps
```

Follow the SQL Server logs:

```bash
docker compose logs -f sqlserver
```

Wait until SQL Server reports that it is ready for client connections. Press `Control + C` to stop following the logs; this does not stop the container.

## 6. Create the PayLink database

The SQL Server image does not automatically create the `PayLinkDB` database. Create it once after SQL Server starts.

You can use Azure Data Studio or another SQL Server client with these connection settings:

| Setting | Value |
|---|---|
| Server | `localhost,1433` |
| Authentication | SQL Login |
| Username | `sa` |
| Password | The local `MSSQL_SA_PASSWORD` value |
| Trust server certificate | Enabled |

Connect, open a new query, and execute:

```sql
CREATE DATABASE PayLinkDB;
```

If the database already exists, do not create it again. The Compose named volume preserves database data when containers are stopped or removed without deleting the volume.

## 7. Build and start the application

Build the Spring Boot image and start both services:

```bash
docker compose up --build -d
```

The Dockerfile uses a Maven build stage with Java 21 to package the application, then copies the generated JAR into a Java 21 runtime image.

Follow the application logs:

```bash
docker compose logs -f app
```

Wait for Spring Boot to finish starting. Press `Control + C` to stop following the logs; the container continues running.

## 8. Verify the setup

Check both services:

```bash
docker compose ps
```

The SQL Server and application services should both be running. The SQL Server health status should become healthy if the configured health check succeeds.

Open the Spring Boot Actuator health endpoint:

```text
http://localhost:8080/actuator/health
```

A successful response should report:

```json
{
  "status": "UP"
}
```

If the endpoint reports an error or the application container exits, inspect the logs:

```bash
docker compose logs app
docker compose logs sqlserver
```

## 9. Common Docker commands

| Task | Command |
|---|---|
| Start services | `docker compose up -d` |
| Build and start services | `docker compose up --build -d` |
| Check service status | `docker compose ps` |
| Follow application logs | `docker compose logs -f app` |
| Follow SQL Server logs | `docker compose logs -f sqlserver` |
| Stop services without removing containers | `docker compose stop` |
| Stop and remove containers/network | `docker compose down` |

**Data warning:** Do not use `docker compose down -v` unless you intentionally want to delete the named SQL Server volume and its stored database data.

## 10. Files involved

The Docker setup uses these files:

- `Dockerfile`: builds the Spring Boot JAR and defines the runtime image.
- `.dockerignore`: excludes unnecessary files and local secrets from the Docker build context.
- `docker-compose.yml`: defines the application and SQL Server services, ports, environment variables, health check, and database volume.
- `.env.example`: documents the required environment variables without real credentials.
- `.env`: local-only values; do not commit this file.
- `src/main/resources/application.properties`: reads database connection settings from environment variables and configures the application.

## 11. Notes for teammates

1. Clone the repository.
2. Copy `.env.example` to `.env` and set a strong local SQL Server password.
3. Start SQL Server with `docker compose up -d sqlserver`.
4. Create the `PayLinkDB` database once.
5. Build and start the project with `docker compose up --build -d`.
6. Verify the containers and health endpoint as described above.

Do not commit local credentials, generated build output, or Docker volume data.
