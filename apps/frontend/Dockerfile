# Build stage
FROM node:20-alpine AS builder
WORKDIR /app

# Copier les fichiers package.json du monorepo
COPY package*.json ./
COPY pnpm-lock.yaml* ./

# Installer pnpm
RUN npm install -g pnpm

# Installer les dépendances
RUN pnpm install --frozen-lockfile

# Copier tout le monorepo
COPY . .

# Build le frontend avec Nx
RUN pnpm exec nx build frontend --prod

# Production stage avec Nginx
FROM nginx:alpine AS production
WORKDIR /usr/share/nginx/html

# Supprimer les fichiers par défaut
RUN rm -rf ./*

# Copier les fichiers buildés
COPY --from=builder /app/dist/apps/frontend ./

# Configuration Nginx pour Angular
COPY apps/frontend/nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost/ || exit 1
