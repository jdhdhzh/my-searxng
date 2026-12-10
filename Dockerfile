FROM searxng/searxng:latest

USER root
COPY --from=caddy:2-alpine /usr/bin/caddy /usr/bin/caddy
COPY settings.yml /etc/searxng/settings.yml
COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT ["/start.sh"]
