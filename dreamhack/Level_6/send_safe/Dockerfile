FROM ubuntu:22.04

RUN apt update
RUN apt install -y socat

COPY ./submission /app
RUN chmod -R 744 /app
WORKDIR /app

EXPOSE 8002
CMD socat TCP-LISTEN:8002,reuseaddr,fork EXEC:./prob