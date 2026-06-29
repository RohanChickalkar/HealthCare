.PHONY: install test lint run pipeline docker

install:
	pip install -e .[dev]

pipeline:
	python -m healthcare_rag.pipelines.run_pipeline --input data/sample/healthcare_docs.jsonl --index-path artifacts/faiss.index --metadata-path artifacts/metadata.json

run: pipeline
	uvicorn healthcare_rag.api.main:app --reload

test:
	pytest

lint:
	ruff check src tests

docker:
	docker compose up --build
