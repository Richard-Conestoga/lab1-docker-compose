# Stage 1: Build stage
FROM debian:bookworm-slim as build

RUN apt-get update && apt-get install -y wget ca-certificates \
    && wget https://ftp.postgresql.org/pub/source/v15.0/postgresql-15.0.tar.gz \
    && tar -xzf postgresql-15.0.tar.gz -C /tmp

RUN mkdir /pg-data

# Stage 2: Final image
FROM debian:bookworm-slim

COPY --from=build /pg-data /var/lib/postgresql/data

RUN apt-get update && apt-get install -y postgresql postgresql-contrib

ENV POSTGRES_USER=myuser
ENV POSTGRES_PASSWORD=mypassword
ENV POSTGRES_DB=mydb

EXPOSE 5432

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["postgres"]
