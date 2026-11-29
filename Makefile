test:
	docker compose exec -e PYTHONPATH=. web pytest tests/