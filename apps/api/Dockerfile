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

# Copier tout le monorepo (nécessaire pour Nx)
COPY . .

# Build seulement l'API avec Nx
RUN pnpm exec nx build api

# Production stage
FROM node:20-alpine AS production
WORKDIR /app

ENV NODE_ENV=production

# Installer curl pour les health checks
RUN apk add --no-cache curl

# Copier les fichiers buildés
COPY --from=builder /app/dist/apps/api ./
COPY --from=builder /app/node_modules ./node_modules

# Créer un utilisateur non-root
RUN addgroup -g 1001 -S nodejs
RUN adduser -S nodejs -u 1001
USER nodejs

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:3000/api/health || exit 1

CMD ["node", "main.js"]
