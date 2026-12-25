
.PHONY: install run migrate makemigrations test check \
        lint format hooks sbom security security-scan clean

# -------------------------
# Project Setup
# -------------------------

install:
	uv sync

run:
	uv run python manage.py runserver

migrate:
	uv run python manage.py migrate

makemigrations:
	uv run python manage.py makemigrations

createsuperuser:
	uv run python manage.py createsuperuser

# -------------------------
# Testing & Code Quality
# -------------------------

test:
	uv run python manage.py test

check:
	uv run python manage.py check

lint:
	uv run ruff check .

format:
	uv run ruff format .

# -------------------------
# Git Hooks
# -------------------------

hooks:
	chmod +x .githooks/*
	git config core.hooksPath .githooks

# -------------------------
# Security: Syft + Grype
# -------------------------

sbom:
	mkdir -p artifacts
	syft dir:. \
		--exclude './.venv/**' \
		--exclude './.git/**' \
		--exclude './**/__pycache__/**' \
		--exclude './artifacts/**' \
		-o json=artifacts/sbom.syft.json

security:
	grype dir:. \
		--exclude './.venv/**' \
		--exclude './.git/**' \
		--exclude './**/__pycache__/**' \
		--exclude './artifacts/**'

security-scan:
	mkdir -p artifacts
	syft dir:. \
		--exclude './.venv/**' \
		--exclude './.git/**' \
		--exclude './**/__pycache__/**' \
		--exclude './artifacts/**' \
		-o json=artifacts/sbom.syft.json
	grype sbom:artifacts/sbom.syft.json || \
		echo "WARNING: Grype encountered a scanning error."

# -------------------------
# Cleanup
# -------------------------

clean:
	rm -rf artifacts/
	find . -type d -name "__pycache__" -exec rm -rf {} +

