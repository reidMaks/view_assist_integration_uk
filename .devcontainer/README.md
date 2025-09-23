# View Assist Development Environment

This dev container provides a complete Home Assistant development environment for the View Assist integration.

## Prerequisites

1. **Docker** installed on your system
2. **VS Code** with the "Dev Containers" extension
3. **GitHub token** for HACS (optional but recommended)

## Setup Instructions

### 1. Configure GitHub Token (Optional)

Edit `.devcontainer/config/secrets.yaml` and replace `your_github_token_here` with your actual GitHub token:

```yaml
github_token: "ghp_your_actual_token_here"
```

To create a GitHub token:
1. Go to GitHub Settings → Developer settings → Personal access tokens
2. Generate a new token with "repo" scope
3. Copy the token and paste it in the secrets file

### 2. Start Development Environment

1. Open this workspace in VS Code
2. When prompted, click "Reopen in Container" or use Command Palette: `Dev Containers: Reopen in Container`
3. Wait for the container to build and start (first time may take several minutes)
4. Home Assistant will be available at http://localhost:8123

### 3. Complete HACS Setup

1. Open Home Assistant at http://localhost:8123
2. Complete the initial setup wizard
3. Go to Configuration → Integrations
4. Click "Add Integration" and search for "HACS"
5. Follow the HACS setup wizard
6. Restart Home Assistant after HACS setup

### 4. Add View Assist Integration

The View Assist integration is automatically linked from your workspace. To add it:

1. Go to Configuration → Integrations
2. Click "Add Integration"
3. Search for "View Assist"
4. Follow the setup wizard

## Development Workflow

### File Structure

- **Integration code**: `/workspace/custom_components/view_assist/` (your local files)
- **HA config**: `/config/` (container's Home Assistant configuration)
- **Custom components**: `/config/custom_components/` (includes symlink to View Assist)

### Making Changes

1. Edit files in your local workspace (`custom_components/view_assist/`)
2. Changes are immediately reflected in the container via bind mount
3. Restart Home Assistant to reload the integration:
   - Configuration → Server Controls → Restart
   - Or use the developer tools

### Debugging

1. **Logs**: Configuration → Logs (or check container logs)
2. **Developer Tools**: Available in Home Assistant sidebar
3. **VS Code debugging**: Python debugger is configured and ready to use

### Useful VS Code Features

- **Python IntelliSense**: Autocomplete and error checking
- **YAML validation**: For Home Assistant configuration files
- **Git integration**: For version control
- **Extensions**: Pre-installed development extensions

## Container Details

- **Base image**: `homeassistant/home-assistant:2025.9`
- **Python environment**: Includes development dependencies
- **Exposed ports**: 8123 (Home Assistant)
- **Volumes**: Workspace and config directories mounted

## Troubleshooting

### Container won't start
- Check Docker is running
- Ensure no other Home Assistant instances are using port 8123
- Check Docker logs: `docker logs view_assist_dev`

### Integration not visible
- Ensure the symlink exists: `/config/custom_components/view_assist`
- Restart Home Assistant
- Check logs for any errors

### HACS issues
- Ensure GitHub token is configured in secrets.yaml
- Check internet connectivity in container
- Restart Home Assistant after HACS installation

### Permission issues
- The container runs as root for simplicity
- Files created in container will be owned by root

## Production Deployment

This environment is for development only. For production:

1. Install via HACS normally
2. Or copy `custom_components/view_assist` to your production HA instance
3. Follow the normal integration setup process