FROM ghcr.io/studyfranco/docker-baseimages-debian:stable-minimal

LABEL maintainer="studyfranco@gmail.com"

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8

ARG DEBIAN_FRONTEND=noninteractive

# Configure multi-suite APT sources (including stable-security and stable-updates) with stable preferred, then install base tools.
RUN set -eux \
    && echo 'Acquire::Languages { "fr"; "de"; "ru"; "en"; "none";};' > /etc/apt/apt.conf.d/docker-no-languages \
    && : > /etc/apt/sources.list \
    && printf '%s\n' \
        'Types: deb deb-src' \
        'URIs: https://deb.debian.org/debian' \
        'Suites: stable stable-updates testing unstable' \
        'Components: main contrib non-free non-free-firmware' \
        'Enabled: yes' \
        'Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg' \
        '' \
        'Types: deb deb-src' \
        'URIs: https://deb.debian.org/debian-security' \
        'Suites: stable-security' \
        'Components: main contrib non-free non-free-firmware' \
        'Enabled: yes' \
        'Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg' \
        > /etc/apt/sources.list.d/debian.sources \
    && printf '%s\n' \
        'Package: *' \
        'Pin: release a=stable' \
        'Pin-Priority: 510' \
        '' \
        'Package: *' \
        'Pin: release a=stable-updates' \
        'Pin-Priority: 510' \
        '' \
        'Package: *' \
        'Pin: release a=stable-security' \
        'Pin-Priority: 510' \
        '' \
        'Package: *' \
        'Pin: release a=testing' \
        'Pin-Priority: 495' \
        '' \
        'Package: *' \
        'Pin: release a=unstable' \
        'Pin-Priority: 490' \
        > /etc/apt/preferences.d/list \
    && apt-get update \
    && apt-get dist-upgrade -y \
    && apt-get install -y locales nano vim less tar wget curl pigz sed unzip iproute2 iputils-ping dnsutils bash-completion procps htop \
    && apt-get autoremove --purge -y \
    && apt-get clean \
    && rm -rf /var/cache/* /var/lib/apt/lists/* /var/log/* /var/tmp/* /tmp/*
