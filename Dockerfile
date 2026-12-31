FROM node:24-bookworm AS dependencies
WORKDIR /app

COPY package*.json ./
RUN npm_config_build_from_source=true npm ci

FROM node:24-bookworm-slim
WORKDIR /app

COPY . .
COPY --from=dependencies /app/node_modules ./node_modules

CMD ["npm", "start"]