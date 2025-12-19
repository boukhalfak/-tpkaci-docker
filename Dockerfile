FROM debian:latest

# Create /root directory and add the env config file
RUN mkdir -p /root

# Create the env config file with the required content
RUN echo "KEY=12345" > /root/.env

# Update package list and install basic utilities
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /root

# Default command
CMD ["/bin/bash"]
