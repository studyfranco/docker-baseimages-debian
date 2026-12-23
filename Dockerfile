FROM curlimages/curl:latest AS cert-provider

FROM debian:stable-slim

LABEL maintainer="studyfranco@gmail.com"

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8

ARG DEBIAN_FRONTEND=noninteractive

COPY --from=cert-provider /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt

# Switch Debian's default stable suite sources (including security updates) to HTTPS before any apt-get update.
RUN set -eux \
    && test -s /etc/ssl/certs/ca-certificates.crt \
    && mkdir -p /usr/lib/ssl \
    && ln -sf /etc/ssl/certs/ca-certificates.crt /usr/lib/ssl/cert.pem \
    && echo 'Acquire::https::CaInfo "/etc/ssl/certs/ca-certificates.crt";' > /etc/apt/apt.conf.d/99cainfo \
    && sed -i 's|http://deb.debian.org/|https://deb.debian.org/|g' /etc/apt/sources.list.d/debian.sources \
    && grep -q 'https://deb.debian.org/' /etc/apt/sources.list.d/debian.sources \
    && ! grep -Eq '^[[:space:]]*URIs:.*http://' /etc/apt/sources.list.d/debian.sources \
    && apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && test -s /etc/ssl/certs/ca-certificates.crt \
    && rm -f /etc/apt/apt.conf.d/99cainfo \
    && { apt-get purge -y sudo || true; } \
    && apt-get dist-upgrade -y \
    && apt-get autoremove --purge -y \
    && apt-get clean \
    && rm -rf /var/cache/* /var/lib/apt/lists/* /var/log/* /var/tmp/* /tmp/*
