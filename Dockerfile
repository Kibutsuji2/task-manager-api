FROM node:20-alpine
WORKDIR /usr/src/app
COPY package*.json ./
RUN npm ci --omit=dev
COPY --chown=node:node . .
RUN mkdir -p logs && chown node:node /usr/src/app logs
ENV PORT=3000
EXPOSE 3000
USER node
CMD ["npm", "start"]
