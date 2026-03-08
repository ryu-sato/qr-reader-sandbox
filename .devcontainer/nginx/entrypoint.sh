#!/bin/sh
set -e

# Install openssl if not available (nginx:alpine doesn't include it)
if ! command -v openssl > /dev/null 2>&1; then
    apk add --no-cache openssl
fi

SSL_DIR=/etc/nginx/ssl
LOCAL_IP="${LOCAL_IP}"

if [ ! -f "$SSL_DIR/cert.pem" ]; then
    echo "Generating self-signed certificate for localhost and $LOCAL_IP ..."
    mkdir -p "$SSL_DIR"
    openssl req -x509 -nodes -newkey rsa:2048 \
        -keyout "$SSL_DIR/key.pem" \
        -out "$SSL_DIR/cert.pem" \
        -sha256 -days 3650 \
        -subj "/CN=devcontainer" \
        -addext "subjectAltName=IP:${LOCAL_IP},IP:127.0.0.1,DNS:localhost"
    echo "Certificate generated."
fi

exec nginx -g 'daemon off;'
