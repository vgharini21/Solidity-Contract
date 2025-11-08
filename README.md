# 🚀 Deploying a Solidity Smart Contract on Sepolia using Brownie & Infura

## 📘 Overview

This project demonstrates how to write, deploy, and verify a **Solidity smart contract** on the **Sepolia testnet** using [Brownie](https://eth-brownie.readthedocs.io/), [MetaMask Developer (Infura)](https://developer.metamask.io/), and the **Etherscan API**.

It walks through the complete setup — from installation and configuration to deployment and verification.

---

## 🧩 Prerequisites

* **Python 3.8+**
* **pipx** (to isolate Brownie environment)
* **Node.js + Ganache CLI** (optional for local testing)
* **MetaMask Wallet** with testnet ETH
* **Infura RPC key** (from [developer.metamask.io](https://developer.metamask.io/))
* **Etherscan API key**

---

## ⚙️ Setup Steps

### 1️⃣ Install Dependencies

```bash
python -m pip install --user pipx
python -m pipx ensurepath
pipx install eth-brownie
```

(Optional)

```bash
npm install -g ganache
ganache
```

### 2️⃣ Initialize the Project

```bash
mkdir brownie-sepolia-demo
cd brownie-sepolia-demo
brownie init
```

### 3️⃣ Project Structure

```
brownie-sepolia-demo/
│
├── contracts/
│   └── SimpleStorage.sol
│
├── scripts/
│   └── deploy.py
│
├── brownie-config.yaml
├── .env
└── build/ (auto-created)
```

---

## 🔑 Environment Variables (`.env`)

```bash
PRIVATE_KEY=your_private_key_here
SEPOLIA_RPC_URL=https://sepolia.infura.io/v3/your_api_key_here
ETHERSCAN_TOKEN=your_etherscan_api_key_here
```

⚠️ **Important:** Do not commit `.env` to GitHub.

---

## ⚙️ Brownie Config (`brownie-config.yaml`)

```yaml
dotenv: .env

compiler:
  solc:
    version: 0.8.24
    optimizer:
      enabled: false

networks:
  sepolia:
    host: ${SEPOLIA_RPC_URL}
    chainid: 11155111
    explorer: https://api-sepolia.etherscan.io/api
    verify: true

wallets:
  from_key: ${PRIVATE_KEY}

etherscan:
  token: ${ETHERSCAN_TOKEN}
```

---

## 💻 Smart Contract (`SimpleStorage.sol`)

```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleStorage {
    uint256 private value;
    event ValueChanged(uint256 newValue, address indexed changedBy);

    function set(uint256 _value) external {
        value = _value;
        emit ValueChanged(_value, msg.sender);
    }

    function get() external view returns (uint256) {
        return value;
    }
}
```

---

## 🧠 Deployment Script (`deploy.py`)

```python
from brownie import SimpleStorage, accounts, network, config

def main():
    print(f"Active network: {network.show_active()}")
    account = accounts.add(config["wallets"]["from_key"])
    print(f"Deploying from: {account.address}")

    storage = SimpleStorage.deploy({"from": account}, publish_source=True)
    print(f"Deployed at: {storage.address}")

    tx = storage.set(42, {"from": account})
    tx.wait(1)
    print(f"Stored value: {storage.get()}")
```

---

## 🚀 Deploy & Verify

```bash
brownie compile
brownie run scripts/deploy.py --network sepolia
```

Expected output:

```
Active network: sepolia
Deploying from: 0xYourAddress
Deployed at: 0x1234abcd...
Stored value: 42
```

---

## ✅ Summary

You have:

* Installed Brownie and dependencies
* Initialized and configured the project
* Written and deployed a Solidity contract
* Verified it on Sepolia using Etherscan
* Learned to debug and fix common issues
