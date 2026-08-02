# Gunakan image Node.js yang ringan
FROM node:18-slim

WORKDIR /app

# Create /data directory for persistent storage (optional volume)
RUN mkdir -p /data

# Copy package files dan install
COPY backend/package*.json ./
RUN npm install --omit=dev

# Copy seluruh folder backend
COPY backend/ .

# Fly/Railway: PORT dari env. Default 8080 (always-on). HF Spaces sering set PORT=7860.
ENV PORT=8080
EXPOSE 8080

CMD ["node", "index.js"]
