# specify the base image
FROM node:14-alpine

WORKDIR /usr/app

# copy paackage.json only to leverage docker cache
COPY ./package.json ./

# Install some dependencies
RUN npm install
COPY ./ ./

# Default command
CMD ["npm", "start"]