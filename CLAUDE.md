# CLAUDE.md

## Project Context

Deploy the full solution architecture on Azure using Infrastructure as Code (Azure CLI + Bicep).

### Architecture
- Virtual Network (10.0.0.0/16) with public and private subnets
- VM: Nginx reverse proxy (public subnet) — SSL offloading, caching, rate limiting, proxy_pass to app server on port 5000
- VM: .NET WebApp server (private subnet) — listens on port 5000
- VM: Bastion Host with Fail2Ban (public subnet) — SSH jump box to reach app server
- Azure Cosmos DB with MongoDB API — database backend
- NSGs enforcing: HTTP/HTTPS from internet to proxy, SSH from internet to bastion only, SSH from bastion to app server, port 5000 from proxy to app server

## How to Work With Me

- Educational context: I am learning Azure IaC (Bicep + Azure CLI)
- Explain every step — what it does and why
- Keep solutions minimalistic — bare minimum to comply with best practices
- No excessive error handling or security overhead

## Terminology

- Use "provision" instead of "deploy" when referring to infrastructure

## Git Commit Messages

Always write thorough git commit messages. Include a clear summary line and a detailed body explaining what was added/changed and why.
