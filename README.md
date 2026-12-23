# Docker Base Image: Debian Slim with Essential Tools

<div align="center">
  
![Github stars](https://badgen.net/github/stars/studyfranco/docker-baseimages-debian?icon=github&label=stars)
![Github forks](https://badgen.net/github/forks/studyfranco/docker-baseimages-debian?icon=github&label=forks)
![Github issues](https://img.shields.io/github/issues/studyfranco/docker-baseimages-debian)
![Github last-commit](https://img.shields.io/github/last-commit/studyfranco/docker-baseimages-debian)
  
</div>

## Overview

Each branch builds the matching GHCR tag for amd64 and arm64. Use a minimal
image for CI or a service with its own package list. Use the full image when
you need additional tools or the existing multi-suite APT preferences.

## Branches and Tags

| Branch | Parent | Contents |
| --- | --- | --- |
| stable-minimal | debian:stable-slim | CA certificates, UTF-8 and Debian stable sources |
| testing-minimal | debian:testing-slim | CA certificates, UTF-8 and Debian testing sources |
| stable | stable-minimal | Stable-first APT preferences, editors and diagnostics |
| testing | testing-minimal | Testing-first APT preferences and a smaller interactive toolset |
| stable-video | stable | Media tools |
| testing-video | testing | Media tools |

## Usage

```Dockerfile
FROM ghcr.io/studyfranco/docker-baseimages-debian:testing-minimal
RUN apt-get update \
    && apt-get install -y --no-install-recommends jq \
    && rm -rf /var/lib/apt/lists/*
```

## Contributing

Contributions are welcome! Please fork the repository and submit a pull request with your enhancements or fixes.

## Acknowledgements

This project is inspired by and based on the work of [LinuxServer.io's Docker Baseimage Debian](https://github.com/linuxserver/docker-baseimage-debian). We extend our gratitude to the LinuxServer.io team for their contributions to the open-source community.

## License

This project is licensed under the GNU General Public License v3.0. See the [LICENSE](LICENSE) file for details.

---

For more information and updates, visit the [GitHub Repository](https://github.com/studyfranco/docker-baseimages-debian).

## Last Update
2026-12-15
