ENV_FILE := .env
COMPOSE_FILE := docker-compose.yml
DOCKER_COMPOSE := docker compose -f $(COMPOSE_FILE)

ifneq (,$(wildcard $(ENV_FILE)))
include $(ENV_FILE)
export
endif

.PHONY: help init up down restart logs ps pull config

help:
	@echo "Available targets:"
	@echo "  make init     - Pull images and start services in background"
	@echo "  make up       - Start services in background"
	@echo "  make down     - Stop and remove services"
	@echo "  make restart  - Restart all services"
	@echo "  make logs     - Follow service logs"
	@echo "  make ps       - Show service status"
	@echo "  make pull     - Pull latest images"
	@echo "  make config   - Validate and print merged compose config"

init: pull up

up:
	$(DOCKER_COMPOSE) up -d

down:
	$(DOCKER_COMPOSE) down

restart: down up

logs:
	$(DOCKER_COMPOSE) logs -f

ps:
	$(DOCKER_COMPOSE) ps

pull:
	$(DOCKER_COMPOSE) pull

config:
	$(DOCKER_COMPOSE) config
