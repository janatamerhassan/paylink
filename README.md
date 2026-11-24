# PayLink

PayLink is a bill-payment and digital-wallet backend built with Java and Spring Boot. It supports the project’s wallet, biller, payment-processing, fee and commission, and notification requirements.

## Technology stack

- **Language:** Java 21
- **Framework:** Spring Boot 4.2.0
- **Build tool:** Maven
- **Database:** Microsoft SQL Server 2022
- **Containerization:** Docker and Docker Compose
- **CI:** GitHub Actions

## Prerequisites

To run the project locally, install:

- Java Development Kit (JDK) 21
- Maven (unless using the included Maven Wrapper)
- Docker Desktop with Docker Compose
- A SQL Server client such as Azure Data Studio, for initial database creation

On Apple Silicon Macs, the SQL Server container is configured to run the AMD64 image through Docker emulation. This may be slower than running a native ARM64 image.

## Run with Docker Compose

1. Clone the repository and open the project directory:

   ```bash
   git clone https://github.com/janatamerhassan/paylink.git
   cd paylink
   ```

2. Create your local environment file by copying the example:

   ```bash
   cp .env.example .env
   ```

   Edit `.env` and replace the placeholder values with a strong SQL Server password. The `MSSQL_SA_PASSWORD` and `DB_PASSWORD` values must match.

   **Do not commit or share your real `.env` file.** It is intended for local development only.

3. Start SQL Server:

   ```bash
   docker compose up -d sqlserver
   ```

4. Wait until SQL Server is ready. Check its status and logs:

   ```bash
   docker compose ps
   docker compose logs -f sqlserver
   ```

5. Create the application database once. Connect to `localhost,1433` using SQL Login, username `sa`, and the password configured in `.env`. Execute:

   ```sql
   CREATE DATABASE PayLinkDB;
   ```

   The SQL Server container does not create `PayLinkDB` automatically. If the database already exists, do not create it again.

6. Build and start the application and database services:

   ```bash
   docker compose up --build -d
   ```

7. Check the containers:

   ```bash
   docker compose ps
   ```

8. Check the application health endpoint:

   [http://localhost:8080/actuator/health](http://localhost:8080/actuator/health)

   A successful response should report `"status": "UP"`.

For the full setup, troubleshooting notes, and useful Docker commands, see [Docker Setup Guide](docs/docker-setup.md).

## Run tests locally

Run the Maven verification lifecycle:

```bash
mvn -B verify
```

If the Maven Wrapper is available in your checkout, you can use:

```bash
./mvnw -B verify
```

## Continuous integration

GitHub Actions runs the CI workflow on pushes to `main`, pull requests targeting `main`, and manual dispatches.

The workflow:

1. Checks out the repository and configures Java 21 (Eclipse Temurin).
2. Runs `./mvnw --batch-mode --no-transfer-progress clean verify` to compile the project and run the Maven verification lifecycle.
3. Builds the Docker image with `docker build --tag paylink:ci .` after the Maven job succeeds.

To view the result, open the repository's **Actions** tab and select **PayLink CI**.

## Project documentation and design

- [Docker setup guide](docs/docker-setup.md)
- [Refined requirements and user stories](docs/requirements.md)
- [Customer use case diagram](docs/design/customer-use-case.puml)
- [Agent use case diagram](docs/design/agent-use-case.puml)
- [Admin use case diagram](docs/design/admin-use-case.puml)
- [External biller use case diagram](docs/design/external-biller-use-case.puml)
- [Support employee use case diagram](docs/design/support-employee-use-case.puml)
- [Payment state diagram](docs/design/payment-state-diagram.puml)

The diagrams are provided as PlantUML source files. Open them in a PlantUML-compatible viewer or IDE extension to render them.

## Project structure

```text
paylink/
├── .github/
│   └── workflows/       # GitHub Actions workflows
├── docs/                # Requirements, setup guide, and design diagrams
├── src/
│   ├── main/            # Spring Boot application
│   └── test/            # Automated tests
├── .dockerignore
├── .env.example
├── .gitignore
├── Dockerfile
├── docker-compose.yml
├── pom.xml
└── README.md
```

Some files in this structure may still be in progress as the CI and Docker skeleton is completed.

## Shared project files

- [PayLink shared Google Drive folder](https://drive.google.com/drive/folders/1vUPXv-m-Cu0GlMJfBzvJkSdh6bhFQYhM)

CI workflow test.
