FROM nginx:alpine

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy our app
COPY index.html /usr/share/nginx/html/index.html

# Copy nginx config template — envsubst fills in CHANNELS_DVR_HOST at startup
COPY nginx.conf /etc/nginx/templates/default.conf.template

# Default: point to Mac Mini. Override in docker-compose.yml if needed.
ENV CHANNELS_DVR_HOST=192.168.4.70:8089

EXPOSE 80
