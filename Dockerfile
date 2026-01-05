FROM postgres:18

# Default database name (can be overridden at runtime)
ENV POSTGRES_DB=tictac_db

# Copy dump and restore script
COPY disease_target_db.dump /docker-entrypoint-initdb.d/
COPY restore.sh /docker-entrypoint-initdb.d/

# Ensure restore script is executable
RUN chmod +x /docker-entrypoint-initdb.d/restore.sh

# Document default port - note that this is determined by run-time env variable
EXPOSE 5432
