FROM caddy:2.11.9-builder-alpine AS builder

RUN caddy-builder github.com/caddy-dns/cloudflare


FROM caddy:2.11.9-alpine

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

# The builder makes the Caddy that runs, so this fails while an update has reached only one of the two FROM lines.
RUN test "$(caddy version | cut -d ' ' -f 1)" = "$CADDY_VERSION"
