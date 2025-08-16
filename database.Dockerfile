FROM mysql:8.0

# Copy initialization script
COPY dump.sql /docker-entrypoint-initdb.d/

# Environment variables will be set by Render
ENV MYSQL_ROOT_PASSWORD=${MYSQL_ROOT_PASSWORD}
ENV MYSQL_DATABASE=${MYSQL_DATABASE}

EXPOSE 3306
