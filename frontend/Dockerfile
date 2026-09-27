FROM node:20-alpine  AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci

FROM node:20-alpine  AS dist
WORKDIR /app
COPY --from=build /app ./
COPY . .
RUN npm run build



FROM nginx 
WORKDIR /usr/share/html
COPY --from=dist /app/dist ./

