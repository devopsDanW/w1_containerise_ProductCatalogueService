# --- Stage 1: validator assets ---
FROM nginx:1.26.2-alpine-slim AS validator

COPY index.html /usr/share/nginx/html/index.html
COPY nginx.conf /etc/nginx/conf.d/default.conf

#check nginx configuration
RUN nginx -t
#check index exist and gt 0
RUN test -s /usr/share/nginx/html/index.html


# --- Stage 2: final image ---
FROM nginx:1.26.2-alpine-slim

COPY --from=validator /etc/nginx/conf.d/default.conf /etc/nginx/conf.d/default.conf
COPY --from=validator /usr/share/nginx/html/index.html /usr/share/nginx/html/index.html
COPY entrypoint.sh /entrypoint.sh

#docker build
RUN chmod +x /entrypoint.sh

EXPOSE 80

#container startup, wait5s, check container's localhost every 30s, bad/gt3s three times, unhealthy
#docker run: healthcheck CMD ENTRYPOINT
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://127.0.0.1/ || exit 1

ENTRYPOINT [ "/entrypoint.sh" ]

