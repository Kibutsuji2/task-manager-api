FROM node:20-alpine
LABEL hountondjigeoffroy2@gmail.com
WORKDIR /usr/src/app
COPY package*.json ./
RUN npm ci --omit=dev
COPY . .
ENV PORT=3000
EXPOSE 3000
USER node
CMD ["npm", "start"]
