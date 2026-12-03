FROM python:3.12-slim
RUN apt-get update && apt-get install -y --no-install-recommends rclone zstd ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh
ENV HOME=/app PYTHONUNBUFFERED=1
CMD ["/app/start.sh"]
