# 1️⃣ Choose a base image
FROM node:20-alpine

# 2️⃣ Set working directory inside container
WORKDIR /app

# 3️⃣ Copy package.json first (layer caching)
COPY package.json ./

# 4️⃣ Copy application code
COPY index.js ./

# 5️⃣ Default command
CMD ["node", "index.js"]
