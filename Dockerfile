FROM ghcr.io/studyfranco/docker-baseimages-debian:stable-minimal

ARG DEBIAN_FRONTEND=noninteractive

# Keep the original suite preferences and interactive tools on this branch.
RUN set -eu \
    && echo "Acquire::Languages { \"fr\"; \"de\"; \"ru\"; \"en\"; \"none\";};" > /etc/apt/apt.conf.d/docker-no-languages \
    && echo "" > /etc/apt/sources.list \
    && echo "Types: deb deb-src\nURIs: https://deb.debian.org/debian\nSuites: stable testing unstable\nComponents: main contrib non-free non-free-firmware\nEnabled: yes\nSigned-By: /usr/share/keyrings/debian-archive-keyring.gpg" > /etc/apt/sources.list.d/debian.sources \
    && echo "Package: *\nPin: release a=stable\nPin-Priority: 510" > /etc/apt/preferences.d/list \
    && echo "Package: *\nPin: release a=testing\nPin-Priority: 495" >> /etc/apt/preferences.d/list \
    && echo "Package: *\nPin: release a=unstable\nPin-Priority: 490" >> /etc/apt/preferences.d/list \
    && apt-get update \
    && apt-get dist-upgrade -y \
    && apt-get install -y --no-install-recommends locales nano vim less tar wget curl pigz sed unzip iproute2 iputils-ping dnsutils bash-completion procps htop \
    && apt-get autoremove --purge -y \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /var/log/apt/*
