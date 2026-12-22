.PHONY: hooks test lint format check security

hooks:
	chmod +x .githooks/*
	git config core.hooksPath .githooks

test:
	uv run python manage.py test

lint:
	uv run ruff check .

format:
	uv run ruff format .

check:
	uv run python manage.py check

security:
	grype dir:. \
		--exclude './.venv/**' \
		--exclude './.git/**' \
		--exclude './**/__pycache__/**'
