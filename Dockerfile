FROM alpine:latest AS base
# Direct download link of the Linux fx.tar.xz archive, resolved by the workflow
# from https://changelogs-live.fivem.net/api/changelog/versions/linux/server
# or from https://docs.fivem.net/docs/server-download/?platform=legacy&os=linux
ARG artifact_url
RUN test -n "$artifact_url" || { echo "The artifact_url build argument is required." >&2; exit 1; } && \
    apk -U add --no-cache curl && \
    curl -fsSL --retry 3 -o /tmp/fx.tar.xz "$artifact_url" && \
    tar xJf /tmp/fx.tar.xz -C /tmp && \
    rm /tmp/fx.tar.xz

FROM scratch
COPY --from=base /tmp/alpine/ /
EXPOSE 30120/tcp 30120/udp 40120
WORKDIR /opt/cfx-server/
ENTRYPOINT ["/opt/cfx-server/run.sh"]
CMD ["/opt/cfx-server/run.sh"]
