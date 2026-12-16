FROM python:3.10-slim-bookworm

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    DEBIAN_FRONTEND=noninteractive

# ffmpeg/aria2 for streaming, nodejs for yt-dlp JS runtime, gcc for tgcrypto,
# libgl/libglib for opencv
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ffmpeg aria2 git nodejs gcc build-essential \
        libgl1 libglib2.0-0 ca-certificates && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt .
RUN python -m pip install --upgrade pip && pip install -r requirements.txt

COPY . .

CMD ["bash", "start"]
