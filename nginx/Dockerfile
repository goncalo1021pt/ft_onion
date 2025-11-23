FROM nginx:alpine

COPY nginx.conf /etc/nginx/nginx.conf

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

# Nginx runs in foreground by default in official image
# No CMD needed - inherited from base image