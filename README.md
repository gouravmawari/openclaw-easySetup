# Mawari Easy OpenClaw

Run [OpenClaw](https://github.com/openclaw/openclaw) with a single command. No onboarding wizard, no manual config, no hassle.

Pass your API key, pick a model, and get a working OpenClaw gateway in seconds.

## Quick Start

### Pull from Docker Hub

```bash
docker pull gauravmawari/openclaw:latest
```

### Run

**Linux / macOS:**

```bash
docker run -d -p 18789:18789 \
  -e API_KEY=your-api-key \
  -e PROVIDER=google \
  -e OPENCLAW_MODEL=google/gemini-2.5-flash \
  --name openclaw \
  --restart unless-stopped \
  gauravmawari/openclaw:latest
```

**Windows (PowerShell):**

```powershell
docker run -d -p 18789:18789 `
  -e API_KEY=your-api-key `
  -e PROVIDER=google `
  -e OPENCLAW_MODEL=google/gemini-2.5-flash `
  --name openclaw `
  --restart unless-stopped `
  gauravmawari/openclaw:latest
```

**Windows (Command Prompt):**

```cmd
docker run -d -p 18789:18789 -e API_KEY=your-api-key -e PROVIDER=google -e OPENCLAW_MODEL=google/gemini-2.5-flash --name openclaw --restart unless-stopped gauravmawari/openclaw:latest
```

### Access

Check the logs for your access URL:

```bash
docker logs openclaw
```

You'll see something like:

```
===========================================
OpenClaw configured!
Open: http://localhost:18789/?token=your-generated-token
===========================================
```

Open that URL in your browser. Done.

## Environment Variables

| Variable | Required | Description | Example |
|----------|----------|-------------|---------|
| `API_KEY` | Yes | Your LLM provider API key | `AIzaSy...` |
| `PROVIDER` | Yes | LLM provider name | `google`, `anthropic`, `openai` |
| `OPENCLAW_MODEL` | No | Model to use (defaults to `google/gemini-2.5-flash`) | `google/gemini-2.5-flash`, `anthropic/claude-sonnet-4-5-20250929`, `openai/gpt-4o` |

## Supported Providers

| Provider | `PROVIDER` value | Example `OPENCLAW_MODEL` |
|----------|-----------------|--------------------------|
| Google | `google` | `google/gemini-2.5-flash`, `google/gemini-2.5-pro` |
| Anthropic | `anthropic` | `anthropic/claude-sonnet-4-5-20250929`, `anthropic/claude-opus-4-5` |
| OpenAI | `openai` | `openai/gpt-4o`, `openai/o3-mini` |

## Persistent Data

To keep your OpenClaw data (conversations, memory, config) across container restarts, mount a volume:

**Linux / macOS:**

```bash
docker run -d -p 18789:18789 \
  -e API_KEY=your-api-key \
  -e PROVIDER=google \
  -e OPENCLAW_MODEL=google/gemini-2.5-flash \
  -v openclaw-data:/home/node/.openclaw \
  --name openclaw \
  --restart unless-stopped \
  gauravmawari/openclaw:latest
```

**Windows (PowerShell):**

```powershell
docker run -d -p 18789:18789 `
  -e API_KEY=your-api-key `
  -e PROVIDER=google `
  -e OPENCLAW_MODEL=google/gemini-2.5-flash `
  -v openclaw-data:/home/node/.openclaw `
  --name openclaw `
  --restart unless-stopped `
  gauravmawari/openclaw:latest
```

## Managing the Container

```bash
# View logs
docker logs openclaw

# Stop
docker stop openclaw

# Start again
docker start openclaw

# Remove and recreate
docker stop openclaw && docker rm openclaw
# Then run the docker run command again

# Go inside the container
docker exec -it openclaw bash

# Update to latest version
docker pull gauravmawari/openclaw:latest
docker stop openclaw && docker rm openclaw
# Then run the docker run command again
```

## Build from Source

If you prefer to build the image yourself:

```bash
git clone https://github.com/gauravmawari/mawari-easy-openclaw.git
cd mawari-easy-openclaw
docker build -t my-openclaw .
```

Then run with `my-openclaw` instead of `gauravmawari/openclaw:latest`.

## How It Works

The image contains OpenClaw pre-installed on Node.js 22 (Debian Bookworm). When the container starts for the first time:

1. The `entrypoint.sh` script checks if config already exists
2. If not, it generates `openclaw.json` (gateway settings, model config) and `auth-profiles.json` (API key) from the environment variables you passed
3. It generates a random gateway token and prints the access URL
4. Starts the OpenClaw gateway with Docker-friendly settings (`bind: lan`, `allowInsecureAuth`, `trustedProxies`)

On subsequent starts, it skips config generation and starts the gateway directly with existing config.

## Requirements

- [Docker](https://docs.docker.com/get-docker/) installed and running
  - **Linux:** Docker Engine
  - **Windows:** Docker Desktop (requires WSL2)
  - **macOS:** Docker Desktop
- An API key from a supported LLM provider

## Troubleshooting

**Port already in use:**

```bash
# Check what's using port 18789
# Linux/macOS:
sudo lsof -i :18789
# Windows (PowerShell):
netstat -ano | findstr :18789

# Use a different port
docker run -d -p 9999:18789 ...
# Then open http://localhost:9999/?token=...
```

**Container stops immediately:**

```bash
# Check exit code
docker ps -a

# Check logs for errors
docker logs openclaw
```

**Can't connect in browser:**

Make sure you're using the full URL with the token from `docker logs openclaw`. Use an incognito/private window if you have connection issues.

**Want to change API key or model:**

Stop and remove the container, delete the volume, and run again with new values:

```bash
docker stop openclaw && docker rm openclaw
docker volume rm openclaw-data
# Run docker run command with new API_KEY, PROVIDER, OPENCLAW_MODEL
```

## License

MIT

## Credits

- [OpenClaw](https://github.com/openclaw/openclaw) — The AI gateway this image packages
- Built by [Gaurav Mawari](https://github.com/gauravmawari)