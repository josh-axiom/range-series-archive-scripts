FROM debian:12-slim

RUN apt-get update \
    && apt-get install -y inotify-tools rsync doas \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /srv/hf-radar-archive-manager
WORKDIR /srv/hf-radar-archive-manager

COPY hf-radar-archive-manager.sh ./

ARG USER_UID=1000

RUN useradd --uid $USER_UID --group nogroup -m -s /bin/bash axiom

COPY --chown=root:$USER_UID --chmod=u=rwx,g=rx,o-rwx fix-perms.sh ./

COPY --chown=root:root --chmod=u=r,g=r,o=r doas.conf /etc/doas.conf

ENTRYPOINT ["/srv/hf-radar-archive-manager/hf-radar-archive-manager.sh"]
