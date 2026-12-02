FROM python:3.12.16-alpine3.24

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

COPY requirements.txt ./
RUN apk upgrade --no-cache && \
    python -m pip install --no-cache-dir -r requirements.txt && \
    addgroup -S -g 10001 app && \
    adduser -S -D -H -u 10001 -G app -h /app -s /sbin/nologin app

COPY --chown=app:app app/ ./app/
USER 10001
EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/health', timeout=2).read()"]

CMD ["python", "-m", "app.server"]
