# TICTAC Disease Target Database (PostgreSQL)

Repo for building the docker image of the TICTAC PostgreSQL database.

Relevant publication:

> _TICTAC: target illumination clinical trial analytics with cheminformatics_  
> _Front. Bioinform., 08 June 2025_

https://www.frontiersin.org/journals/bioinformatics/articles/10.3389/fbinf.2025.1579865/full`

## Quick start

Modify and run the [pull_db.sh](pull_db.sh) script to load the DB into docker container `tictac-db`.

It will take a few minutes to build the database (should be <5 minutes). After this is done you can access the DB like so (modify according to what you used for your env vars used in [pull_db.sh](pull_db.sh)):

`psql -d tictac_db -h localhost -U tictac_user -p 5532`

## How the Docker Hub image was built

1. Download the DB dump file from dropbox: [link](https://www.dropbox.com/scl/fi/pieadsb7rodp1cm7g2ydz/disease_target_db.dump?rlkey=bink0j4bca3yk6wxe9z3kydne&st=f9ojb9d9&dl=0)
2. Move the dump file to this directory:

   ```
   mv ~/Downloads/disease_target_db.dump .
   ```

3. Build image:

   ```
   docker build -t unmtransinfo/tictac_db:pg18 .
   ```

4. Add tags to image:

   ```
   docker tag unmtransinfo/tictac_db:pg18 unmtransinfo/tictac_db:v1
   docker tag unmtransinfo/tictac_db:pg18 unmtransinfo/tictac_db:latest
   ```

5. Login: `docker login`

6. Push: `docker push unmtransinfo/tictac_db --all-tags`
