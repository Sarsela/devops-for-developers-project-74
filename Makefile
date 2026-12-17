setup:
	docker compose run --rm app make setup

start:
	docker compose up

test:
	docker compose -f docker-compose.yml up --abort-on-container-exit --exit-code-from app

ci:
	docker compose -p blog-test -f docker-compose.yml up --abort-on-container-exit --exit-code-from app; \
	EXIT_CODE=$$?; \
	docker compose -p blog-test -f docker-compose.yml down -v; \
	exit $$EXIT_CODE


lint:
	docker compose run --rm app make lint
