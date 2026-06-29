FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends build-essential && rm -rf /var/lib/apt/lists/*

COPY pyproject.toml README.md ./
COPY src ./src
COPY data ./data

RUN pip install --no-cache-dir -e .

RUN python -m healthcare_rag.pipelines.run_pipeline \
    --input data/sample/healthcare_docs.jsonl \
    --index-path artifacts/faiss.index \
    --metadata-path artifacts/metadata.json

EXPOSE 8000
CMD ["uvicorn", "healthcare_rag.api.main:app", "--host", "0.0.0.0", "--port", "8000"]
