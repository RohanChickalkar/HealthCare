# Healthcare RAG Data Platform

Production-grade reference project for a **Data Engineer / GenAI Engineer** portfolio.

It shows how to build an AI-ready data platform that ingests healthcare-style documents, validates data quality, creates retrieval-ready chunks, indexes embeddings, and exposes a FastAPI RAG service.

> Built to showcase: Python, SQL-style transformations, ETL/ELT design, data quality, FastAPI, RAG, vector search, Docker, CI/CD, Terraform structure, observability, and production documentation.

## Architecture

```mermaid
flowchart LR
    A[Raw Healthcare Docs JSONL] --> B[Ingestion Pipeline]
    B --> C[Data Quality Validation]
    C --> D[Chunking + Metadata Enrichment]
    D --> E[Embedding Provider]
    E --> F[FAISS Vector Index]
    F --> G[FastAPI Retrieval API]
    G --> H[LLM/RAG Response]
```

## Features

- Config-driven ingestion pipeline
- Data validation rules for required fields and duplicate IDs
- Chunking with metadata preservation
- Local deterministic embedding fallback for offline demos
- FAISS vector index support
- FastAPI service with `/health`, `/search`, and `/rag/answer`
- Structured logging and request IDs
- Unit tests with pytest
- Dockerfile and docker-compose
- GitHub Actions CI pipeline
- Terraform skeleton for AWS deployment

## Quick Start

```bash
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -e .[dev]
python -m healthcare_rag.pipelines.run_pipeline --input data/sample/healthcare_docs.jsonl --index-path artifacts/faiss.index --metadata-path artifacts/metadata.json
uvicorn healthcare_rag.api.main:app --reload
```

Open:

```text
http://127.0.0.1:8000/docs
```

## Docker

```bash
docker compose up --build
```

## Example API Call

```bash
curl -X POST http://127.0.0.1:8000/rag/answer \
  -H "Content-Type: application/json" \
  -d '{"question":"What should I check for duplicate eligibility records?","top_k":3}'
```

## Project Structure

```text
src/healthcare_rag/
  api/              FastAPI application
  pipelines/        ingestion, chunking, indexing pipeline
  retrieval/        embeddings, FAISS store, RAG service
  quality/          validation checks
  observability/    logging utilities
  config/           settings
infra/terraform/    deployment skeleton
tests/              unit tests
.github/workflows/  CI pipeline
```

## Resume Talking Points

- Built a production-style RAG data platform using Python, FastAPI, FAISS, and ETL pipelines.
- Implemented validation, chunking, metadata enrichment, embedding generation, vector indexing, and retrieval APIs.
- Added CI/CD, Docker, structured logging, test coverage, and Terraform deployment scaffolding.
- Designed the project around healthcare-style documents with data quality, traceability, and scalable architecture in mind.
