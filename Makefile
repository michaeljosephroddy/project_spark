include .env
export

GO := /usr/local/go/bin/go

run:
	$(GO) run ./cmd/api

dev:
	air

build:
	$(GO) build -o bin/project_spark ./cmd/api

tidy:
	$(GO) mod tidy

migrate:
	psql $(DATABASE_URL) -f migrations/001_bootstrap.sql

.PHONY: run dev build tidy migrate
