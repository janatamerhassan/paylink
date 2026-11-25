# Technical Implementation Notes

This document records implementation choices and technical questions related to the requirements. These notes support implementation planning; they do not add or change the business requirements or NFR targets.

## NFR-3 — Biller outage recovery

The project brief does not define a separate recovery-time objective for restoring an unavailable biller. No additional recovery-time target is assumed. The required behavior while a biller is unavailable is defined by NFR-3 and the related functional requirements US-FR-11, US-FR-12, and US-FR-13.

## NFR-5 — Audit record representation

Automated actions should identify the responsible system or service as the actor. The reason for an action may be recorded as an action type, a reason field, or a linked operation reference, provided that it remains traceable. Administrative actions are included in the NFR-5 audit-coverage target.

## NFR-6 — Test coverage implementation

### Selected tool

JaCoCo is the selected coverage tool for the Java/Maven project. It can be configured in the Maven `pom.xml` and integrated with the JUnit 5 and Spring Boot test suite and CI pipeline to generate a line-coverage report.

### Decisions to finalize during implementation

1. **Domain-logic coverage scope:** Identify the packages or modules that count as domain logic and explicitly configure any exclusions in JaCoCo.
2. **CI enforcement:** Decide whether the CI pipeline should fail automatically when JaCoCo reports less than the required 70% line coverage. The 70% minimum remains the requirement regardless of this enforcement choice.
