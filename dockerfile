FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    python3 \
    python3-yaml \
    git \
    && rm -rf /var/lib/apt/lists/*

COPY feed.py /usr/bin/feed.py
COPY --chmod=755 entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

