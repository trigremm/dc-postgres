# makefile_postgres.mk
# PostgreSQL commands (all run inside Docker, no host dependencies)

.PHONY: pg-shell pg-databases pg-backup pg-backup-shell

pg-shell:
	$(DC_BIN) exec postgres psql -U $${POSTGRES_USER} -d $${POSTGRES_DB}

pg-databases:
	$(DC_BIN) exec postgres psql -U $${POSTGRES_USER} -c "\l"

pg-backup:
	@touch .env.pgbackup
	$(DC_BIN) run --rm pgbackup

pg-backup-shell:
	@touch .env.pgbackup
	$(DC_BIN) run --rm -it --entrypoint bash pgbackup
