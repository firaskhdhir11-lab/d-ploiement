# Stage 1: builder
FROM node:16-alpine AS builder
WORKDIR /app

# copy only package files and install first for caching
COPY package.json package-lock.json* ./
RUN npm install --production

# copy application code
COPY . .

# Stage 2: production
FROM node:16-alpine

# create a non-root user
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
WORKDIR /app
COPY --from=builder /app ./
USER appuser

# default environment values; overridden by compose
ENV PORT=3000
ENV DB_HOST=database
ENV DB_PORT=5432
ENV DB_NAME=tasksdb
ENV DB_USER=postgres
ENV DB_PASSWORD=postgres

EXPOSE $PORT

HEALTHCHECK --interval=30s --timeout=10s --start-period=40s --retries=3 \
  CMD wget -qO- http://localhost:${PORT}/health || exit 1

CMD ["npm", "start"]
