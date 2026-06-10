FROM node:18-alpine 

WORKDIR /app

COPY package.json package-lock.json* ./

# Avoid running package install scripts (which may require source files not yet copied)
# Fix typo of triple-dash and ignore scripts during install
RUN npm ci --omit=dev --ignore-scripts

COPY . .

USER node

EXPOSE 3000

ENV NODE_ENV=production

CMD ["npm", "start"]