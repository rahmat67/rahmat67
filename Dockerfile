FROM n8n:latest

# Install additional tools if needed
RUN apk add --no-cache curl

# Expose the default n8n port
EXPOSE 5678

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=40s --retries=3 \
  CMD curl -f http://localhost:5678/healthz || exit 1

# Start n8n
CMD ["n8n"]
