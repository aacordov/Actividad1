FROM golang:1.21
WORKDIR /app
COPY main.go .
ENV GO111MODULE=off
RUN go build -o app
CMD ["./app"]