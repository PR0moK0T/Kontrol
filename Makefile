.PHONY: env setup dev ci test

env:
	test -f .env || cp .env.example .env

setup: env
	docker compose run --rm app make setup

dev:
	docker compose up

ci:
	docker compose -p blog-test -f docker-compose.yml up --build --abort-on-container-exit --exit-code-from app; \
	code=$$?; \
	docker compose -p blog-test -f docker-compose.yml down -v; \
	exit $$code

test: ci
