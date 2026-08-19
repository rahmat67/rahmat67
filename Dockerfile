# Use the official n8n image
FROM n8nio/n8n:latest

# Working directory used by the n8n image
WORKDIR /home/node

# Expose the n8n port
EXPOSE 5678

# Default env vars (override in docker-compose or Codespaces)
ENV N8N_PORT=5678 \
    N8N_HOST=0.0.0.0 \
    GENERIC_TIMEZONE=UTC

# Start n8n
CMD ["n8n", "start"]
