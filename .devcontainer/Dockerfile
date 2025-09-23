FROM homeassistant/home-assistant:2025.9

# Install additional dependencies for development
RUN apk add --no-cache \
    git \
    bash \
    curl \
    wget \
    nano \
    vim \
    htop \
    iputils-ping \
    net-tools \
    openssh-client

# Install Python development dependencies
RUN pip install --no-cache-dir \
    black \
    pylint \
    isort \
    pytest \
    pytest-homeassistant-custom-component \
    pre-commit \
    homeassistant-stubs

# Create workspace directory
RUN mkdir -p /workspace

# Copy setup script
COPY setup.sh /tmp/setup.sh
RUN chmod +x /tmp/setup.sh

# Set working directory
WORKDIR /config

# Expose Home Assistant port
EXPOSE 8123

# Use the original entrypoint
ENTRYPOINT ["/init"]