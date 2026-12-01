# BusinessOS Voice Khata: zero-dependency Node app, so the image is just Node + the source.
FROM node:20-alpine

ENV NODE_ENV=production \
    PORT=3000
WORKDIR /app

# No npm dependencies today; copying package.json first keeps the layer cache useful if some are added.
COPY package.json ./
COPY server.js ./
COPY public ./public

USER node
EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD node -e "fetch('http://127.0.0.1:'+(process.env.PORT||3000)+'/').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"

CMD ["node", "server.js"]
