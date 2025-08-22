FROM golang:alpine AS builder

COPY . /app

WORKDIR /app

RUN GOOS=linux GOARCH=amd64 go build -o webook .

FROM alpine AS runner

COPY --from=builder /app /app
WORKDIR /app

RUN chmod a+x webook
ENTRYPOINT [ "./webook" ]
