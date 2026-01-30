FROM ubuntu:22.04

RUN sed -i "s/http:\/\/archive.ubuntu.com/http:\/\/mirrors.tuna.tsinghua.edu.cn/g" /etc/apt/sources.list \
    && apt-get update && apt-get -y upgrade \
    && apt-get install -y xinetd \
    && apt-get autoclean && apt-get clean

COPY ./pwn /
COPY ./ctf.xinetd /etc/xinetd.d/ctf
COPY ./entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

RUN useradd -m ctf \
    && chmod 755 /pwn \
    && echo 'ctf - nproc 1500' >>/etc/security/limits.conf

ENTRYPOINT ["/entrypoint.sh"]

EXPOSE 8888
