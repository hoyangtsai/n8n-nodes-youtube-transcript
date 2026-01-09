FROM n8nio/n8n:latest

USER root

# Install Puppeteer dependencies
RUN apk update && \
    apk add --no-cache \
    nmap \
    udev \
    chromium \
    harfbuzz \
    freetype \
    ttf-freefont \
    nss

# Install the YouTube transcript plugin
RUN cd /usr/local/lib/node_modules/n8n && \
    npm install @anpigon/n8n-nodes-youtube-transcript

USER node

ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium-browser