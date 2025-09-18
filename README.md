# Office Equipment API

A Spring Boot REST API for managing office equipment.  
Includes **PostgreSQL** database integration, **Flyway** migrations, **Testcontainers** for integration tests, and **JaCoCo** for coverage reports.

## Features
- Manage office equipment (CRUD endpoints)
- PostgreSQL database with Flyway migrations
- Integration tests using Testcontainers
- Code coverage with JaCoCo
- Built with Maven and Spring Boot

## Tech Stack
- Java 17
- Spring Boot 3.4.x
- PostgreSQL
- Flyway
- Lombok
- Testcontainers
- JaCoCo

##Database
Flyway is configured for PostgreSQL:
- URL: jdbc:postgresql://localhost:5432/appdb
- User: appuser
- Password: pirate
  
## Run locally
```bash
mvn clean install
mvn spring-boot:run

