FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        socat \
        ca-certificates \
        libc6=2.35-0ubuntu3.11 \
        libc-bin=2.35-0ubuntu3.11 && \
    apt-mark hold libc6 libc-bin && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash pwnshadow

COPY bin/* /home/pwnshadow/

RUN chown -R root:pwnshadow /home/pwnshadow && \
    chmod -R 750 /home/pwnshadow

WORKDIR /home/pwnshadow
USER pwnshadow

EXPOSE 13334
CMD ["sh", "./init.sh"]
