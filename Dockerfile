FROM ghcr.io/mhsanaei/3x-ui:latest

RUN apk add --no-cache nginx && mkdir -p /run/nginx

COPY nginx.conf /etc/nginx/nginx.conf
COPY start.sh /start.sh
RUN chmod +x /start.sh

ENV XUI_ENABLE_FAIL2BAN=false \
    XUI_SKIP_HSTS=true

EXPOSE 8000

ENTRYPOINT ["/start.sh"]
