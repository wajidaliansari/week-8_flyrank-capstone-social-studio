# Architecture & APIs

## API Endpoints
* `POST /posts` - To ingest a new blog post
* `GET /variants` - To fetch generated social media variants
* `PUT /variants/:id/approve` - To approve a variant draft
* `POST /schedule` - To schedule a variant for publishing
* `GET /publish-history` - To check publishing status and history

## Architecture Flow
Blog Post → Ingestion → Generation → Validation → Review → Scheduling → Publishing