# Use official Node LTS image
FROM node:18-bullseye-slim

# Install system dependencies: tesseract, poppler-utils
RUN apt-get update && apt-get install -y --no-install-recommends \
    tesseract-ocr \
    poppler-utils \
    build-essential \
    ca-certificates \
  && rm -rf /var/lib/apt/lists/*

# Create app directory
WORKDIR /usr/src/app

# Copy package files first (for layer caching)
COPY package.json package-lock.json* ./

# Install Node dependencies
RUN npm install --production

# Copy app code
COPY . .

# Expose port
EXPOSE 3000

# Use environment variables from .env when running
CMD ["node", "src/app.js"]
