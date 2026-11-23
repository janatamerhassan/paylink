# paylink

a bill-payment and wallet backend.

## Tech stack
Java 21, Spring Boot, PostgreSQL, Docker, GitHub Actions

## Run it
```bash
git clone https://github.com/janatamerhassan/paylink.git
cd paylink
docker compose up --build
```
Then open http://localhost:8080/actuator/health

Then open http://localhost:8080/actuator/health

## Run the tests
mvn verify

## Design diagrams

The diagrams are stored as PlantUML files in `docs/design/`.

- [Customer use case diagram](docs/design/customer-use-case.puml)
- [Agent use case diagram](docs/design/agent-use-case.puml)
- [Admin use case diagram](docs/design/admin-use-case.puml)
- [External biller use case diagram](docs/design/external-biller-use-case.puml)
- [Support employee use case diagram](docs/design/support-employee-use-case.puml)
- [Payment state diagram](docs/design/payment-state-diagram.puml)

Open a diagram link to view its PlantUML source. To see the rendered diagram, open the file in a PlantUML-compatible viewer or IDE extension.

## Shared project files

- [PayLink shared Google Drive folder](https://drive.google.com/drive/folders/1vUPXv-m-Cu0GlMJfBzvJkSdh6bhFQYhM)

## Project structure
`/docs`        requirements, design diagrams, ADRs, prompt log
`/src`         application code

## Team
Names and who led what (Phase 1 roles)
