FROM node:20-alpine AS deps
WORKDIR /app


FROM node:20-alpine AS builder
WORKDIR /app

COPY --from=deps /app/node_modules ./node_modules




# =========================================
# 3. Production runtime
# =========================================
FROM node:20-alpine AS runner
WORKDIR /app
EXPOSE 3000