FROM node:22-bookworm

RUN npm install -g openclaw

ENV OPENCLAW_HOME=/home/node

USER node

RUN mkdir -p /home/node/.openclaw

WORKDIR /home/node

COPY --chown=node:node entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

EXPOSE 18789

ENTRYPOINT ["/entrypoint.sh"]
