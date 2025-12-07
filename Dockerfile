# Use a small Node image
FROM node:18-alpine

# Create app directory
WORKDIR /app

# Copy package files first (better caching)
COPY package*.json ./

# Install dependencies
RUN npm install --production

# Copy the rest of the app
COPY . .

# Expose the port your Express app uses (usually 3000)
EXPOSE 3000

# Use npm start by default
CMD ["npm", "start"]
