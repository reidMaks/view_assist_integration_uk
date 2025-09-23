#!/bin/bash

echo "Starting View Assist development environment setup..."

# Wait for Home Assistant to initialize
sleep 10

# Create necessary directories
mkdir -p /config/custom_components
mkdir -p /config/www
mkdir -p /config/themes

# Install HACS if not already installed
if [ ! -d "/config/custom_components/hacs" ]; then
    echo "Installing HACS..."
    cd /config/custom_components
    wget -q -O hacs.zip https://github.com/hacs/integration/releases/latest/download/hacs.zip
    unzip -q hacs.zip
    rm hacs.zip
    echo "HACS installed successfully!"
else
    echo "HACS already installed"
fi

# Create symlink for View Assist integration if not exists
if [ ! -L "/config/custom_components/view_assist" ]; then
    echo "Creating symlink for View Assist integration..."
    ln -sf /workspace/custom_components/view_assist /config/custom_components/view_assist
    echo "View Assist integration linked successfully!"
else
    echo "View Assist integration already linked"
fi

# Create themes directory with empty theme for the include
if [ ! -f "/config/themes/empty.yaml" ]; then
    echo "# Empty theme file" > /config/themes/empty.yaml
fi

# Set ownership
chown -R root:root /config

# Create completion marker
touch /config/.setup_complete

echo "Setup completed! View Assist integration is ready for development."
echo "Home Assistant will be available at http://localhost:8123"
echo ""
echo "To complete HACS setup:"
echo "1. Go to Home Assistant Configuration -> Integrations"
echo "2. Add HACS integration and follow the setup wizard"
echo "3. Restart Home Assistant after HACS setup"
echo ""
echo "View Assist integration should be automatically available in:"
echo "Configuration -> Integrations -> Add Integration -> View Assist"