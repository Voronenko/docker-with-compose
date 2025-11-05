FROM docker:19.03.15

ARG VCS_REF
ARG BUILD_DATE

# Metadata
LABEL org.label-schema.vcs-ref=$VCS_REF \
      org.label-schema.name="cdci-helm-kubectl" \
      org.label-schema.url="https://hub.docker.com/r/slavko1aequus/docker-compose/" \
      org.label-schema.vcs-url="https://github.com/voronenko/cdci-docker-compose-ecr" \
      org.label-schema.build-date=$BUILD_DATE

# Rust is required by cryptography module, starting 3.3.2.
RUN apk add --no-cache py3-pip python3-dev libffi-dev openssl-dev curl gcc libc-dev make rust cargo bash git && \
    pip3 install docker-compose awscli

ADD https://github.com/mikefarah/yq/releases/download/v4.4.1/yq_linux_amd64 /usr/local/bin/yq
RUN chmod +x /usr/local/bin/yq

COPY slacktee /usr/local/bin
RUN chmod +x /usr/local/bin
