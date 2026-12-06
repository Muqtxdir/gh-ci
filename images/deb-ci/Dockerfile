# syntax=docker/dockerfile:1.29

FROM zarya

SHELL ["/bin/bash", "-euxo", "pipefail", "-c"]

ENV DEBIAN_FRONTEND=noninteractive

COPY --link apt.conf /etc/apt/apt.conf.d/90deb-ci

RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt/lists,sharing=locked \
    --mount=type=tmpfs,target=/var/log <<-EOT
    apt-get update
    apt-get install -y --no-install-recommends \
        build-essential debhelper devscripts equivs pkgconf fakeroot \
        lintian eatmydata ca-certificates git apt-utils tini
EOT

ENTRYPOINT ["tini", "--"]
CMD ["/bin/bash"]
