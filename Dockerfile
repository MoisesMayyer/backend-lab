FROM python:3.14-slim

COPY --from=ghcr.io/astral-sh/uv:0.13.10 /uv /bin/uv

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    UV_PYTHON_DOWNLOADS=never \
    PATH="/app/.venv/bin:$PATH"

WORKDIR /app

COPY pyproject.toml uv.lock .python-version ./
RUN uv sync --locked --no-cache --python /usr/local/bin/python

COPY exercicios/ ./exercicios/

WORKDIR /app/exercicios/fastapi/fundamentos_api

EXPOSE 8000

CMD ["python", "-m", "uvicorn", "ex001:app", "--host", "0.0.0.0", "--port", "8000"]
