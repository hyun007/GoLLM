FROM node:22-alpine
WORKDIR /app
COPY package*.json ./
# Alpine security updates, then the app's dependencies. npm goes afterwards:
# the container only runs `node index.js`, and npm's own bundled packages
# (tar, sigstore, pacote, ...) were most of the image's scanner findings.
RUN apk upgrade --no-cache \
    && npm ci --omit=dev \
    && rm -rf /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/corepack \
        /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack /root/.npm
COPY . .
CMD ["node", "index.js"]
