setup:
	docker compose run --rm app make setup

start:
	docker compose up

test:
	docker compose -f docker-compose.yml up --abort-on-container-exit --exit-code-from app

ci:
	docker compose -f docker-compose.yml up --abort-on-container-exit --exit-code-from app

lint:
	docker compose run --rm app make lint
