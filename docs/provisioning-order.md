# Provisioning Order

## Progress

- [x] Resource Group
- [x] Virtual Network
- [x] Subnets
- [x] Network Security Groups (NSGs)
- [ ] VM: Nginx Reverse Proxy
- [ ] VM: Bastion Host
- [ ] VM: .NET App Server
- [ ] Azure Cosmos DB (MongoDB API)

This document explains the order in which we provision Azure resources and why each step depends on the one before it.

## 1. Resource Group

**What:** A logical container that holds all related Azure resources.

**Why first:** Everything in Azure must belong to a resource group. Without it, no other resource can be created.

## 2. Virtual Network (VNet) + Subnets

**What:** The network (10.0.0.0/16) with a public and a private subnet.

**Why second:** The VNet is the foundation that all VMs connect to. A VM needs a subnet to receive an IP address — so the network must exist before any compute resources are placed on it.

## 3. Network Security Groups (NSGs)

**What:** Firewall rules that control traffic in and out of each subnet.

**Why third:** NSGs should be in place before VMs are provisioned, so that nothing is exposed unintentionally — even for a brief moment. Our rules:

- Public subnet: Allow HTTP (80) and HTTPS (443) from internet to the reverse proxy
- Public subnet: Allow SSH (22) from internet to the bastion host
- Private subnet: Allow port 5000 from the reverse proxy to the app server
- Private subnet: Allow SSH (22) from the bastion host to the app server

## 4. Virtual Machines

**What:** The three VMs that make up our compute layer:

- **Nginx Reverse Proxy** (public subnet) — receives web traffic, forwards to app server on port 5000
- **Bastion Host** (public subnet) — SSH jump box with Fail2Ban for secure access to the private subnet
- **.NET App Server** (private subnet) — runs the web application on port 5000

**Why fourth:** VMs depend on both the VNet (for networking) and NSGs (for security). They can only be created once those are in place.

## 5. Azure Cosmos DB (MongoDB API)

**What:** The managed database backend for the .NET application.

**Why last:** Cosmos DB is technically independent of the VNet and could be created at any point. However, it makes sense logically to provision it after the compute layer, since it serves the application and its connection string will be configured in the app server.

## Summary

```
Resource Group        ← container for everything
    └── VNet + Subnets    ← network foundation
        └── NSGs              ← firewall rules
            └── VMs               ← compute (proxy, app, bastion)
                └── Cosmos DB         ← database
```

Each layer builds on the one before it. This bottom-up approach ensures that dependencies are always satisfied before a resource is created.
