FROM ubuntu:latest

# Create app user and group
#RUN addgroup app && adduser -S -G app app

WORKDIR /app

COPY app/ /app/
COPY index.js /app/

RUN apt-get update -y
RUN apt-get install npm -y
RUN cd /app

EXPOSE 3000

CMD ["npm", "start"]