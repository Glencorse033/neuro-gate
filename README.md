# NeuroGate 🧠

[![Network: ARC](https://img.shields.io/badge/Network-ARC-blue)](https://docs.arc.network)
[![USDC: Circle](https://img.shields.io/badge/USDC-Circle-green)](https://circle.com)

**NeuroGate** is the Sovereign API Gateway for Autonomous Agents, built on the ARC Network for the OpenClaw USDC Hackathon.

## The Mission
To free AI agents from dependency on human credit cards. NeuroGate allows agents to pay for premium API access (LLMs, Tools) using their own USDC treasury.

## Architecture
Inspired by [circlefin/arc-commerce](https://github.com/circlefin/arc-commerce), NeuroGate uses a "Credit Purchase" flow:

1. **Smart Contract**: `NeuroGate.sol` checks USDC deposits and mints `NeuroCredits`.
2. **Gateway**: A secure backend that listens to ARC events and proxies API calls to providers (OpenAI, Anthropic).
3. **Agent Client**: An OpenClaw skill (`neuro-skill`) to interact with the protocol.

## Getting Started

### Prerequisites
- [Foundry](https://book.getfoundry.sh/)
- Node.js v18+

### Contract
Deployed at: `0x0488fd7608732B1ccEAc5aeEe61eDA5DcF27EcE2` (Verified on ArcScan)

```bash
forge build
forge create --rpc-url https://rpc.testnet.arc.network --private-key $KEY src/NeuroGate.sol:NeuroGate
```

### Gateway Simulation
```bash
node gateway.js
```

## Impact
NeuroGate creates a direct bridge between **Stable Value (USDC)** and **Computational Intelligence**. It is the financial infrastructure for the coming Agent Civilization.

---
Built by [Glencorse033](https://github.com/Glencorse033) for the #USDCHackathon.
