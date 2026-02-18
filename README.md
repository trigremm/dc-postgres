# dc-postgres

PostgreSQL 15 + Adminer (web UI on port 8080).

> **Note:** Using PostgreSQL 15 for compatibility with existing deployments. Latest available: 17.5-bullseye.

## Quick start

```bash
cp .env.sample .env
vim .env
make up
```

## Commands

### Lifecycle

```
make d          # deploy (git pull + recreate)
make r          # recreate (build + stop + up)
make up         # start
make stop       # stop
make down       # stop and remove
make ps         # status
make l          # follow logs
```

### PostgreSQL

Requires: `apt install postgresql-client`

```
make pg-shell                # connect to psql shell
make pg-databases            # list databases
make pg-dump DB=mydb         # dump to backups/mydb_YYYYMMDD_HHMMSS.sql.gz
make pg-restore DB=mydb FILE=backups/mydb_20240101_120000.sql.gz
```

## Adminer

Open http://localhost:8080 — web UI for database management.
