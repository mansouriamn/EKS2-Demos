FROM python:3.12-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1
ENV APP_VERSION=v1
ENV APP_ENV=classroom

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

RUN groupadd --gid 10001 appgroup && \
    useradd --uid 10001 --gid 10001 appuser

COPY --chown=10001:10001 app.py .

USER 10001:10001

EXPOSE 8080

CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "2", "--access-logfile", "-", "--error-logfile", "-", "app:app"]
