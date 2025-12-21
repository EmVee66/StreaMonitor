# syntax=docker/dockerfile:1

FROM python:3.12-slim

ENV PYCURL_SSL_LIBRARY=openssl

# Install dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    libcurl4-openssl-dev \
    libssl-dev \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt requirements.txt
RUN pip3 install -r requirements.txt

COPY *.py ./
COPY streamonitor ./streamonitor

EXPOSE 5010
CMD [ "python3", "Downloader.py"]


