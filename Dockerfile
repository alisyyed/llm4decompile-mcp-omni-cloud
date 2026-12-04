FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends git curl ca-certificates gcc g++ binutils make && rm -rf /var/lib/apt/lists/*
COPY . /app
RUN if [ -f requirements.txt ]; then pip install --no-cache-dir -r requirements.txt; fi
ENV PORT=8787
EXPOSE 8787
CMD ["sh", "-c", "python3 llm4decompile_mcp_cloud_launcher.py --port ${PORT:-8787}"]
