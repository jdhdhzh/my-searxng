FROM searxng/searxng:latest

USER root
RUN apk add --no-cache caddy
COPY settings.yml /etc/searxng/settings.yml
COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT ["/start.sh"]
