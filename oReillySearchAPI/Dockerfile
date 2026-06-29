FROM ubuntu:22.04
RUN apt update && apt install -y python3 python3-dev python3-requests cron

COPY . .

RUN crontab crontab

CMD ["crond", "-f"]
