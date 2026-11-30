# Make browsers revalidate the bundle on every load (see the file).
COPY ./docker/no-cache.conf /etc/nginx/conf.d/no-cache.conf

# Serve the wasm build's .mjs module as JavaScript (see the file).
COPY ./docker/mime.conf /etc/nginx/conf.d/mime.conf

# Cross-origin isolation, so the wasm renderer can use its worker thread.
COPY ./docker/isolation.conf /etc/nginx/conf.d/isolation.conf
