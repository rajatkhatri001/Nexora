FROM node:20-alpine  AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci

FROM node:20-alpine 
WORKDIR /app
COPY --from=build /app ./
COPY . .
CMD ["npm", "src/server.js"]