FROM debian:12-slim

RUN apt-get update \
    && apt-get install -y inotify-tools rsync doas \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /srv/hf-radar-archive-manager
WORKDIR /srv/hf-radar-archive-manager

COPY hf-radar-archive-manager.sh ./

ARG USER_NAME=fspermfixer
ARG USER_UID=5000

RUN useradd --uid $USER_UID --group nogroup -m -s /bin/bash fspermfixer

COPY --chown=root:root --chmod=u=r,g=r,o=r <<EOF /etc/doas.conf
permit nopass $USER_NAME cmd /usr/bin/chmod
EOF


ENTRYPOINT ["/srv/hf-radar-archive-manager/hf-radar-archive-manager.sh"]
