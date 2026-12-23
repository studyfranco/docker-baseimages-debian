FROM ghcr.io/studyfranco/docker-baseimages-debian:stable-minimal

LABEL maintainer="studyfranco@gmail.com"

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux \
    && echo "Types: deb deb-src\nURIs: https://deb.debian.org/debian\nSuites: stable testing unstable\nComponents: main contrib non-free non-free-firmware\nEnabled: yes\nSigned-By: /usr/share/keyrings/debian-archive-keyring.gpg" > /etc/apt/sources.list.d/debian.sources \
    && echo "Package: *\nPin: release a=testing\nPin-Priority: 495" >> /etc/apt/preferences.d/list \
    && echo "Package: *\nPin: release a=unstable\nPin-Priority: 490" >> /etc/apt/preferences.d/list \
    && apt-get update \
    && apt-get install -y nano less wget curl pigz unzip bash-completion \
    && apt-get autoremove --purge -y \
    && apt-get clean \
    && rm -rf /var/cache/* /var/lib/apt/lists/* /var/log/* /var/tmp/* /tmp/*
