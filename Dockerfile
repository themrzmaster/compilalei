FROM python:3.12-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends curl poppler-utils \
    && rm -rf /var/lib/apt/lists/*

COPY registry ./registry
COPY build ./build
COPY results ./results
COPY web ./web
COPY tools ./tools

ENV PORT=8080
EXPOSE 8080

CMD ["sh", "-c", "python3 tools/serve_ui.py --host 0.0.0.0 --port ${PORT:-8080}"]
