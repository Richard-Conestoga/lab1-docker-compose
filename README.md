# Docker Multi-Service (Lab 1)

This Lab demonstrates a multi-container using **Docker Compose** including MySQL + phpMyAdmin, PostgreSQL + pgAdmin4, persistent volumes, scaling, and multi-stage builds.

## Setup Steps

### MySQL + phpMyAdmin
1. Create docker-compose.yml file inside mysql-docker folder.
2. Run the services: docker-compose up -d
3. Access phpMyAdmin at http://localhost:8081
    * MYSQL_ROOT_PASSWORD: root_password
    * MYSQL_DATABASE: student_db
    * MYSQL_USER: student_user
    * MYSQL_PASSWORD: student_password


### Persistent Volumes
1. MySQL use named volumes (mysql_data) to store database files.
2. Data persists even if containers are stopped or removed.


### PostgreSQL + pgAdmin
1. Create docker-compose.yml file inside postgre-docker folder.
2. Run the services: docker-compose up -d
3. Access phpMyAdmin at http://localhost:8082
    * PGADMIN_DEFAULT_EMAIL: admin@school.com
    * PGADMIN_DEFAULT_PASSWORD: admin123
4. pgAdmin depends on PostgreSQL with a healthcheck to ensure the database is ready.
5. Guarantees GUI services start after their databases are fully initialized.

### Scaling Services
1. Scaling PostgreSQL replicas for demo .
2. Create docker-compose.yml file in root folder.
3. Run the services: docker-compose -f up --scale postgres=3 -d


### Multi-stage build example
1. Dockerfile with stages for image creation
2. Uses debian-slim as build.