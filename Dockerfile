FROM public.ecr.aws/docker/library/nginx:1.30.9-alpine@sha256:f4d899d80aace5e118306956588eb256be0a1bcac97058d98e4788cd1c9082d5 AS runtime
WORKDIR /srv/azelzat
COPY nginx.conf /etc/nginx/nginx.conf
COPY site/ ./
USER nginx
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 CMD wget -q -O /dev/null http://127.0.0.1:3000/healthz || exit 1
ENTRYPOINT ["nginx", "-g", "daemon off;"]
