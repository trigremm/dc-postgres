# makefile_postgres.mk
# PostgreSQL client commands (requires: apt install postgresql-client)

include .env

PG_HOST := 127.0.0.1
PG_PORT := 5432
PSQL_CMD := PGPASSWORD=$(POSTGRES_PASSWORD) psql -h $(PG_HOST) -p $(PG_PORT) -U $(POSTGRES_USER)
PGDUMP_CMD := PGPASSWORD=$(POSTGRES_PASSWORD) pg_dump -h $(PG_HOST) -p $(PG_PORT) -U $(POSTGRES_USER)

.PHONY: pg-shell pg-databases pg-dump pg-restore

pg-shell:
	$(PSQL_CMD) -d $(POSTGRES_DB)

pg-databases:
	$(PSQL_CMD) -c "\l"

pg-dump:
	@test -n "$(DB)" || (echo "Usage: make pg-dump DB=mydb" && exit 1)
	@mkdir -p backups
	$(PGDUMP_CMD) $(DB) | gzip > backups/$(DB)_$$(date +%Y%m%d_%H%M%S).sql.gz
	@echo "Dumped to backups/"
	@ls -1t backups/ | head -3

pg-restore:
	@test -n "$(DB)" || (echo "Usage: make pg-restore DB=mydb FILE=backups/mydb_20240101_120000.sql.gz" && exit 1)
	@test -n "$(FILE)" || (echo "Usage: make pg-restore DB=mydb FILE=backups/mydb_20240101_120000.sql.gz" && exit 1)
	gunzip -c $(FILE) | $(PSQL_CMD) -d $(DB)
