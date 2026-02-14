.DEFAULT_GOAL := help

.PHONY: up down reset psql logs status help

CONTAINER_NAME := practical-sql-container

POSTGRES_USER ?= practical_sql_user
POSTGRES_DB ?= practical_sql_db

CYAN := \033[0;36m
RESET := \033[0m

up: ## Start all services
	docker compose up -d

down: ## Stop all services
	docker compose down

reset: ## Reset everything: stop containers, remove volumes, restart fresh
	docker compose down -v
	docker compose up -d

psql: ## Open a psql shell connected to the database
	docker exec -it $(CONTAINER_NAME) psql -U $(POSTGRES_USER) -d $(POSTGRES_DB)

logs: ## Tail logs for all services
	docker compose logs -f

status: ## Show running container status
	docker compose ps

help: ## Show this help message
	@echo "Usage:"
	@echo "  make $(CYAN)<target>$(RESET)"
	@echo ""
	@echo "Targets:"
	@grep -E '^[a-zA-Z_-]+:.*##' $(MAKEFILE_LIST) | \
		awk -F ':.*## ' '{ printf "  $(CYAN)%-15s$(RESET) %s\n", $$1, $$2 }'
