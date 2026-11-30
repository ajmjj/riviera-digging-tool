# The Loki image has no shell or probe tool, so its compose healthcheck could not run (research R8).
# This adds only a static busybox for `busybox wget --spider` of its own readiness URL.
FROM busybox:1.38.0-musl@sha256:80e38f9a1b39188b8bdb28879178edb322a4402b081a9aedda1924609decd6f6 AS busybox

FROM grafana/loki:3.7.11@sha256:4c86f2ad5003304c8da84d29da2279b04eb999d716f8089c88e4fa4a44b0781e
COPY --from=busybox /bin/busybox /bin/busybox
