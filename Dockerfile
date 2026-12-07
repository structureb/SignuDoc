FROM node:24-bookworm-slim

WORKDIR /app

# Installer toutes les dépendances,
# y compris les dépendances de développement
COPY package*.json ./
RUN npm ci --include=dev

# Copier le code source
COPY . .

# Configuration production
ENV NODE_ENV=production
ENV PORT=3000
ENV HOSTNAME=0.0.0.0

# Compiler Next.js
RUN npm run build

# Créer le répertoire de stockage
RUN mkdir -p /app/.data/storage

EXPOSE 3000

# Migrer la base puis démarrer
CMD ["sh", "-c", "npm run db:migrate && npm run start"]
