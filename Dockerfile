# Dockerfile — Containerize hello.py
# Uses a minimal Python image to keep the container lightweight.

FROM python:3.12-slim

LABEL maintainer="DevOps Intern"
LABEL description="Simple container that runs hello.py"

# Set working directory inside the container
WORKDIR /app

# Copy the application script
COPY hello.py .

# Run the script on container startup
CMD ["python", "hello.py"]
