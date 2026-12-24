FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM node:22-alpine
WORKDIR /app
# Remove npm: it is not needed to run server.js and its bundled transitive
# dependencies are not part of the application's dependency tree.
RUN apk upgrade --no-cache && rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/build ./build
COPY server.js .
EXPOSE 3001
CMD ["node", "server.js"]
