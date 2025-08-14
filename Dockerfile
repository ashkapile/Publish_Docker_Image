FROM ubuntu:latest

# Create app user and group
RUN addgroup app && adduser -S -G app app

WORKDIR /application

COPY app /application/
COPY app.js /application/

RUN apt-get update -y && \
    apt-get install npm -y && \
    cd app

ENTRYPOINT [ "node" ]
CMD [ "app.js", "3000"]


