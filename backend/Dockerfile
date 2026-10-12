FROM node:20-alpine  AS deps
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev

FROM node:20-alpine 
WORKDIR /app
RUN apk add --no-cache curl 
COPY --from=deps --chown=node:node /app/node_modules ./node_modules
COPY  --chown=node:node . .
USER node
EXPOSE 8888
CMD ["node", "src/server.js"]