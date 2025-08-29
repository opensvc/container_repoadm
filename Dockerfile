FROM debian:stable

LABEL org.opencontainers.image.title="repoadm" \
      org.opencontainers.image.vendor="OpenSVC" \
      org.opencontainers.image.description="deb/apt repo management tool" \
      org.opencontainers.image.version="1.0.0" \
      org.opencontainers.image.authors="contact@opensvc.com" \
      org.opencontainers.image.source="https://github.com/opensvc/container_repoadm" \
      org.opencontainers.image.created="2025-08-29"

RUN apt update && \
  DEBIAN_FRONTEND=noninteractive apt install -qy --no-install-recommends \
  bash \
  bzip2 \
  createrepo-c \
  curl \
  gnupg \
  openssh-server \
  reprepro \
  rpm \
  strace \
  unar \
  unzip \
  vim-tiny \
  xz-utils

ADD sshd_config /sshd_config
ADD repodata.motd /etc/repodata.motd
ADD run.sh /run.sh
RUN chmod +x /run.sh

CMD ["/run.sh"]
