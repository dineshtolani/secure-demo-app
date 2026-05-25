########################################
# Builder Stage
########################################

FROM node:20-alpine AS builder

WORKDIR /app

COPY app/package*.json ./

RUN npm ci --omit=dev

COPY app/ .

########################################
# Runtime Stage
########################################

FROM gcr.io/distroless/nodejs20-debian12

WORKDIR /app

COPY --from=builder /app /app

USER 10001

ENV NODE_ENV=production

EXPOSE 3000

CMD ["server.js"]
