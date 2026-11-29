FROM docker.io/vs69/mltb:latest

WORKDIR /usr/src/app
RUN chmod 777 /usr/src/app

COPY . .
RUN chown -R 1000:1000 /usr/src/app

USER 1000

EXPOSE 80
CMD ["bash", "start.sh"]
