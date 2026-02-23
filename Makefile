.PHONY: help up down logs ps lint test test-unit test-integration build proto

help:
	@echo "Доступные команды:"
	@echo "  make up                 - поднять инфраструктуру"
	@echo "  make down               - остановить инфраструктуру"
	@echo "  make down-v             - остановить и удалить данные"
	@echo "  make logs               - логи всех контейнеров"
	@echo "  make ps                 - статус контейнеров"
	@echo "  make proto              - сгенерировать код из .proto"
	@echo "  make lint               - запустить линтер"
	@echo "  make test               - все тесты"
	@echo "  make test-unit          - unit тесты"
	@echo "  make test-integration   - integration тесты"
	@echo "  make build              - собрать Docker образы"

up:
	docker compose -f infra/docker-compose.yml up -d

down:
	docker compose -f infra/docker-compose.yml down

down-v:
	docker compose -f infra/docker-compose.yml down -v

logs:
	docker compose -f infra/docker-compose.yml logs -f

ps:
	docker compose -f infra/docker-compose.yml ps

proto:
	bash scripts/generate-proto.sh

lint:
	golangci-lint run ./...

test: test-unit test-integration

test-unit:
	go test -v -short ./...

test-integration:
	go test -v -run Integration ./...

build:
	docker compose -f infra/docker-compose.yml build
