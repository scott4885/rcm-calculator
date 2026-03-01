FROM nginx:alpine

# Copy site files
COPY index.html /usr/share/nginx/html/index.html

# Custom nginx config: gzip, caching headers
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
