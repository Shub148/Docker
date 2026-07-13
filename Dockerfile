FROM node:20

WORKDIR /testapp

ENV MONGO_DB_USERNAME=admin \
    MONGO_DB_PWD=qwerty

COPY package*.json ./

RUN npm install

COPY . .


CMD ["node", "server.js"]

