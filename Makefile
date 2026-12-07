# Convenience targets for local development.
BACKEND  := backend/drf_ecommerce
FRONTEND := frontend

.PHONY: help install backend migrate makemigrations test frontend lint build

help: ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-16s %s\n", $$1, $$2}'

install: ## Install backend and frontend dependencies
	cd $(BACKEND) && pip install -r requirements.txt
	cd $(FRONTEND) && npm install

backend: ## Run the Django dev server on :8000
	cd $(BACKEND) && python manage.py runserver

migrate: ## Apply database migrations
	cd $(BACKEND) && python manage.py migrate

makemigrations: ## Create migrations for model changes
	cd $(BACKEND) && python manage.py makemigrations

test: ## Run the backend test suite
	cd $(BACKEND) && python manage.py test

frontend: ## Run the Vite dev server on :5173
	cd $(FRONTEND) && npm run dev

lint: ## Lint the frontend
	cd $(FRONTEND) && npm run lint

build: ## Build the frontend for production
	cd $(FRONTEND) && npm run build
