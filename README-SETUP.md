# n8n AI Starter Kit with Caddy & .local Domains

This is a modified version of the [official n8n AI Starter Kit](https://github.com/n8n-io/self-hosted-ai-starter-kit) that uses Caddy as a reverse proxy and provides access via `.local` domains.

## 🚀 Quick Start

```bash
# Start the stack
./scripts/start.sh

# Or with GPU support (NVIDIA)
./scripts/start.sh gpu

# Or with AMD GPU
./scripts/start.sh gpu-amd
```

## 🌐 Service URLs

- **n8n Workflow Automation**: https://n8n.local:8443
- **Ollama LLM API**: https://ollama.local:8443  
- **Qdrant Vector Database**: https://qdrant.local:8443
- **HTTP fallback**: http://n8n.local:8081 (and others)

## 📦 What's Included

- ✅ **n8n**: Low-code automation platform with AI nodes
- ✅ **Ollama**: Self-hosted LLM server (CPU/GPU support)
- ✅ **Qdrant**: Vector database for embeddings
- ✅ **PostgreSQL**: Database for n8n
- ✅ **Caddy**: Reverse proxy with automatic HTTPS
- ✅ **Local DNS**: Automatic `/etc/hosts` management

## 🔧 Key Features

- **Local HTTPS**: Self-signed certificates via Caddy
- **No Port Conflicts**: Uses ports 8081 (HTTP) and 8443 (HTTPS)
- **GPU Support**: Optional NVIDIA/AMD GPU acceleration
- **Persistent Data**: All data stored in Docker volumes
- **Auto-Setup**: DNS entries and certificates handled automatically

## 🛠️ Management Commands

```bash
# View logs
docker compose logs -f

# Stop services
docker compose --profile cpu down

# Update services
docker compose --profile cpu pull
docker compose --profile cpu up -d

# Check service status
docker compose ps
```

## 📚 Getting Started

1. Visit https://n8n.local:8443 to set up n8n
2. The demo workflow will be automatically imported
3. Wait for Ollama to download the llama3.2 model
4. Start building your AI workflows!

## 🔒 Security Notes

- Self-signed certificates (expect browser warnings)
- Default database password is set in `.env`
- Services are isolated in Docker network
- Only Caddy exposes ports to the host

## 🐛 Troubleshooting

**Certificate warnings**: Normal for local development, accept them in your browser

**Services not accessible**: 
- Check if DNS entries were added: `ping n8n.local`
- Verify services are running: `docker compose ps`
- Check logs: `docker compose logs caddy`

**Port conflicts**: 
- The setup uses 8081/8443 to avoid conflicts with Docker Desktop
- Modify docker-compose.yml if needed

## 📁 Directory Structure

```
automate/
├── caddy/
│   └── Caddyfile              # Reverse proxy configuration
├── scripts/
│   ├── start.sh               # Main startup script
│   └── setup-local-dns.sh     # DNS management
├── docker-compose.yml         # Service definitions
├── .env                       # Environment variables
└── shared/                    # Shared folder for n8n file access
```

Based on the official n8n self-hosted AI starter kit with Caddy integration for local development.