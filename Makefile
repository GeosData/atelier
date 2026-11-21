SERVICE := atelier
REGION := us-central1
PROJECT := geosdata
PAGES_PROJECT := atelier

.PHONY: deploy deploy-api deploy-web

deploy: deploy-api deploy-web

deploy-api:
	gcloud run services describe $(SERVICE) --region $(REGION) --project $(PROJECT) --format='value(metadata.name)'
	cd api && gcloud run deploy $(SERVICE) --source . --region $(REGION) --project $(PROJECT) --quiet

deploy-web:
	cd web && npm ci && npm run build
	cd web && npx wrangler pages deploy dist --project-name $(PAGES_PROJECT) --branch main
