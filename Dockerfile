# Use NGINX as the base image
FROM nginx:1.23

# Copy built web files to container
COPY ./build/web /usr/share/nginx/html

# Make browsers revalidate the bundle on every load (see the file).
COPY ./docker/no-cache.conf /etc/nginx/conf.d/no-cache.conf

# Serve the wasm build's .mjs module as JavaScript (see the file).
COPY ./docker/mime.conf /etc/nginx/conf.d/mime.conf

# Cross-origin isolation, so the wasm renderer can use its worker thread.
COPY ./docker/isolation.conf /etc/nginx/conf.d/isolation.conf

# The NGINX container exposes port 80 by default
# and starts automatically, so there's no need
# to specify an entrypoint or command.
