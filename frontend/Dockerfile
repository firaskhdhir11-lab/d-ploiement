FROM nginx:alpine

WORKDIR /usr/share/nginx/html

# copy static files and configuration
COPY index.html .
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Create cache directory with proper permissions
RUN mkdir -p /var/cache/nginx/client_temp && \
    chmod -R 777 /var/cache/nginx && \
    chmod -R 755 /usr/share/nginx/html

# default backend URL (override in Compose)
ENV API_URL=http://backend:3000

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
  CMD wget -qO- http://localhost/ || exit 1

ENTRYPOINT ["/entrypoint.sh"]
CMD ["nginx","-g","daemon off;"]
