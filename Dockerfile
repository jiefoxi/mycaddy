ARG CADDY_VERSION=2.11.9

FROM caddy:${CADDY_VERSION}-builder AS builder

ARG CADDY_VERSION
ENV GOSUMDB=off

RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    xcaddy build "v${CADDY_VERSION}" \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/W0n9/caddy_waf_t1k --replace github.com/chaitin/t1k-go=github.com/W0n9/t1k-go@latest

FROM caddy:${CADDY_VERSION}

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
