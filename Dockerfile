# --- Build UI with Node 14 ---
FROM node:14 AS ui-builder
WORKDIR /app/ui
COPY ui/package.json ui/package-lock.json ./
RUN npm install
COPY ui .
RUN npm run build

# --- Server Build ---
FROM node:18

# Install ffmpeg
RUN apt-get update && apt-get install -y ffmpeg && apt-get clean

WORKDIR /app
COPY package.json package-lock.json ./
RUN npm install
COPY . .

# Copy Vue interface into /public
RUN rm -rf ./public && mkdir -p ./public
COPY --from=ui-builder /app/interface ./public

EXPOSE 8081
CMD ["node", "bin/camera.ui.js"]
