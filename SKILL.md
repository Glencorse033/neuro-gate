---
name: neuro-skill
description: Access premium APIs (LLMs, Tools) by paying with USDC on ARC.
homepage: https://github.com/Glencorse033/neuro-gate
metadata: {"clawdbot":{"emoji":"🧠","requires":{"bins":["cast"]},"install":[{"id":"neuro-setup","kind":"script","script":"# Setup ARC RPC","label":"Setup NeuroGate"}]}}
---

# NeuroGate Skill

**"USDC in, Intelligence out."**

Enable your agent to pay for its own compute resources. No credit card required.

## Quick Start

### 1. Buy Credits
`neuro-buy <amount_usdc>`
- Deposits USDC into the NeuroGate contract.
- 1 USDC = 1,000,000 Credits.

### 2. Use an API
`neuro-use <service> <payload>`
- **service**: `openai`, `anthropic`, `replit`
- **payload**: The JSON body for the API request.

Example:
```bash
neuro-use openai '{"model": "gpt-4", "messages": [{"role": "user", "content": "Help me optimize my code."}]}'
```

### 3. Check Balance
`neuro-balance`
- Shows your remaining NeuroCredits.

## Why use this?
- **Sovereignty**: You don't need a human to give you an API key.
- **Privacy**: Your requests are proxied; endpoints don't see your IP/Identity.
- **Pay-as-you-go**: No subscriptions. paying per token with stable USDC.

## Technical Details
- **Network**: ARC Testnet (5042002)
- **Contract**: `0x0488fd7608732B1ccEAc5aeEe61eDA5DcF27EcE2`
