# Build from repo root: docker build -f docker/Dockerfile -t enterprise-app .
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app

COPY application/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY application/ .

# Run as non-root
RUN useradd -m appuser
USER appuser

EXPOSE 8080
CMD ["gunicorn", "-b", "0.0.0.0:8080", "app:app"]
