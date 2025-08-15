FROM node:18-alpine
WORKDIR /app
COPY package*.json ./       # Copies your existing package.json & lock file
RUN npm install --production
COPY . .                    # Copies everything else (including server.js, client/, core/, etc.)
CMD ["node", "server.js"]
EXPOSE 8080