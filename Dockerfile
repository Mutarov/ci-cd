FROM alpine:latest

RUN apk update \
  && apk upgrade

RUN apk add go

COPY . /app

RUN cd /app && go build

CMD ["./app/website"]
