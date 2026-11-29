# ===================== STAGE 1: Build React + Three.js Frontend =====================
FROM node:20-alpine AS client-builder
WORKDIR /app/client

COPY client/package*.json ./
RUN npm install --no-audit --no-fund

COPY client/ ./
RUN npm run build

# ===================== STAGE 2: Production Node.js + Socket.io + PostgreSQL =====================
FROM node:20-alpine AS runner
WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

COPY server/package*.json ./server/
RUN npm install --prefix server --omit=dev --no-audit --no-fund

COPY server/ ./server/
COPY --from=client-builder /app/client/dist ./client/dist

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD wget -qO- http://127.0.0.1:3000/api/health || exit 1

CMD ["node", "server/index.js"]
