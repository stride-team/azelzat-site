FROM scratch
ARG TARGETARCH
ADD runtime/nginx-rootfs-${TARGETARCH:-amd64}.tar.gz /
LABEL org.opencontainers.image.base.name="public.ecr.aws/docker/library/nginx:1.30.9-alpine"
LABEL org.opencontainers.image.base.digest="sha256:f4d899d80aace5e118306956588eb256be0a1bcac97058d98e4788cd1c9082d5"
WORKDIR /srv/azelzat
COPY nginx.conf /etc/nginx/nginx.conf
COPY site/ ./
USER nginx
EXPOSE 3000
STOPSIGNAL SIGQUIT
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 CMD ["/bin/busybox","wget","-q","-O","/dev/null","http://127.0.0.1:3000/healthz"]
ENTRYPOINT ["/usr/sbin/nginx","-g","daemon off;"]
