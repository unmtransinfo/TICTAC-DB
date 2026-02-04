# Bash script to pull/load DB from image

DB_NAME="tictac_db"
DB_USER="tictac_user"
DB_PASSWORD="tictactoe"
DB_PORT=5532

# this password is for the postgres superuser, which has destructive privileges (e.g., DROP TABLE)
# we need to provide it to run pg_restore, but note that we only connect to the read-only DB_USER in the API 
POSTGRES_PASSWORD="postgresPass" 

docker run -d \
     --name tictac-db \
     -e DB_USER=${DB_USER} \
     -e DB_PASSWORD=${DB_PASSWORD} \
     -e DB_NAME=${DB_NAME} \
     -e POSTGRES_PASSWORD=${POSTGRES_PASSWORD} \
     -p ${DB_PORT}:5432 \
     unmtransinfo/tictac_db:latest
