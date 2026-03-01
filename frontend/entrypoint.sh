#!/bin/sh
# substitute environment variables in the HTML file
envsubst '$$API_URL' < /usr/share/nginx/html/index.html > /tmp/index.html && mv /tmp/index.html /usr/share/nginx/html/index.html
exec "$@"
