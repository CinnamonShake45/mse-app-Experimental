# Use lightweight Node image
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Install dependencies first (cache optimization)
COPY package*.json ./
RUN npm ci --omit=dev

# Copy application code
COPY . .

# Set environment
ENV NODE_ENV=production

# Expose port (matches app.js + docker-compose)
EXPOSE 3000

# Start app
CMD ["node", "app.js"]