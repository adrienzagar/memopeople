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
RUN pnpm exec nx build frontend --configuration=production

# Vérifier ce qui est créé (debug)
RUN echo "=== Frontend build output ===" && ls -la dist/apps/frontend/
RUN echo "=== Browser folder content ===" && ls -la dist/apps/frontend/browser/

# Production stage avec Nginx
FROM nginx:alpine AS production

# CORRECTION: Copier SEULEMENT le contenu du dossier browser/
COPY --from=builder /app/dist/apps/frontend/browser /usr/share/nginx/html

# Copier la configuration Nginx
COPY apps/frontend/nginx.conf /etc/nginx/conf.d/default.conf

# Installer wget pour health check
RUN apk add --no-cache wget

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
