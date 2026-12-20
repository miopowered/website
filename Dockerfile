FROM node:24.24.0-alpine as build

WORKDIR /app
COPY package.json package-lock.json .

RUN npm ci

COPY . .

RUN npm run docs:build

FROM nginx:1.31.11-alpine as runtime

COPY ./nginx.conf /etc/nginx/nginx.conf
COPY --from=build /app/.vitepress/dist /usr/share/nginx/html

EXPOSE 80