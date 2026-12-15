# mycaddy

Custom Caddy build with:

- `github.com/caddy-dns/cloudflare`
- `github.com/W0n9/caddy_waf_t1k` (with `github.com/chaitin/t1k-go` replaced by `github.com/W0n9/t1k-go@latest`)

Multi-arch image (`linux/amd64`, `linux/arm64`):

```sh
docker pull ghcr.io/jiefoxi/mycaddy:latest
```

GitHub Actions checks daily for a new [Caddy release](https://github.com/caddyserver/caddy/releases). When a new version appears and `ghcr.io/jiefoxi/mycaddy:<version>` is not yet published, it builds that version and pushes `latest`, `<version>` and `v<version>` tags to GHCR. It also builds on pushes to `main` that change the `Dockerfile` or workflow, and can be run manually with an optional Caddy version.
