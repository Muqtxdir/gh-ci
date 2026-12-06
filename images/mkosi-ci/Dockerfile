# syntax=docker/dockerfile:1.29

FROM ghcr.io/muqtxdir/container-images/zarya:latest

LABEL org.opencontainers.image.title="mkosi-ci" \
      org.opencontainers.image.description="mkosi on zarya latest, for building os images." \
      org.opencontainers.image.source="https://github.com/Muqtxdir/gh-ci"

SHELL ["/bin/bash", "-euxo", "pipefail", "-c"]

ENV DEBIAN_FRONTEND=noninteractive

COPY --link apt.conf /etc/apt/apt.conf.d/90mkosi-ci

# mkosi, with the package managers and keyrings to build debian, ubuntu,
# fedora, opensuse and arch images, and oras and skopeo to push them
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt/lists,sharing=locked \
    --mount=type=tmpfs,target=/var/log <<-EOT
    apt-get update
    apt-get install -y --no-install-recommends tini ca-certificates git mkosi oras skopeo \
        debian-archive-keyring ubuntu-keyring systemd zstd \
        dnf rpm distribution-gpg-keys \
        zypper \
        pacman-package-manager makepkg archlinux-keyring
EOT

STOPSIGNAL SIGTERM

ENTRYPOINT ["tini", "--"]
CMD ["mkosi"]
