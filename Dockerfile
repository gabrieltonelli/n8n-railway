FROM docker.n8n.io/n8nio/n8n:latest
USER root
RUN npm install -g x
USER node
CMD ["n8n", "start"]