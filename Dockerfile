FROM golang:1.25-alpine AS build
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/media-relay ./cmd/relay

FROM alpine:3.20
RUN apk add --no-cache ca-certificates tzdata
WORKDIR /app
COPY --from=build /out/media-relay /app/media-relay
ENV BIND=0.0.0.0 ADMIN_PORT=8600 RELAY_PORT=8601 DATA_FILE=/app/data/data.json
EXPOSE 8600 8601
VOLUME ["/app/data"]
ENTRYPOINT ["/app/media-relay"]
