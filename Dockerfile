# Etapa 1: instala las dependencias de la app
FROM node:26-slim AS deps
WORKDIR /app
COPY app/package.json app/package-lock.json ./
RUN npm ci --omit=dev

# Etapa 2: solo lo necesario para correr
FROM gcr.io/distroless/nodejs26-debian13:nonroot
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY --chmod=644 app/index.js ./
ENV PORT=3000
EXPOSE 3000
USER 65532
CMD ["index.js"]
