FROM ubuntu@sha256:278628f08d4979fb9af9ead44277dbc9c92c2465922310916ad0c46ec9999295

RUN apt update
RUN apt install -y socat
RUN useradd -m planner

COPY ./deploy/flag /flag
COPY ./deploy/tiny_planner /tiny_planner

RUN chmod 755 /tiny_planner
RUN chmod 444 /flag

EXPOSE 5000
USER planner
CMD socat TCP-LISTEN:5000,reuseaddr,fork EXEC:/tiny_planner
