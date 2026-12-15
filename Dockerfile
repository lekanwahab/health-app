# Please choose from the below set of Docker commands to complete your Dockerfile:

# COPY
# RUN
# ADD
# EXPOSE
# FROM
# CMD
# PUSH
# PULL
# WORKDIR


FROM mirror.gcr.io/library/node:18-alpine 
WORKDIR /app
COPY app.js backendApi.js package-lock.json package.json  ./
COPY public ./public
RUN npm install
EXPOSE 8080 
CMD  ["node", "app.js"]

