FROM python:3.11-slim

WORKDIR /app

# Copy HTML file as index.html
COPY prozessberater.html index.html

# Expose port
EXPOSE 8080

# Run Python HTTP server
CMD ["python", "-m", "http.server", "8080"]
