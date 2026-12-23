FROM debian:testing-slim

LABEL maintainer="studyfranco@gmail.com"
ENV LANG=C.UTF-8 LC_ALL=C.UTF-8
ARG DEBIAN_FRONTEND=noninteractive

# Keep Debian's signed, suite-specific sources, including stable security updates.
RUN set -eu \
    && apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && test -s /etc/ssl/certs/ca-certificates.crt \
    && sed -i 's|http://deb.debian.org/|https://deb.debian.org/|g' /etc/apt/sources.list.d/debian.sources \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /var/log/apt/*
