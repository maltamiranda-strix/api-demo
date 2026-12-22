# ---- Etapa de build: instala dependencias y herramientas ----
FROM node:20-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY src ./src
COPY test ./test
RUN npm test && npm prune --omit=dev

# ---- Etapa productiva: solo runtime + dependencias de producción ----
FROM node:14.0.0-alpine AS runtime
ENV NODE_ENV=production
# El runtime no necesita gestores de paquetes (herramientas de desarrollo)
RUN rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx \
    /opt/yarn* /usr/local/bin/yarn /usr/local/bin/yarnpkg
WORKDIR /app
COPY --from=build /app/node_modules ./node_modules
COPY --from=build /app/src ./src
COPY package.json ./
USER node
EXPOSE 3000
CMD ["node", "src/index.js"]
