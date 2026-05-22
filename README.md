```markdown
# Safe ERC20 Lottery Protocol

A decentralized, time-bound lottery protocol that securely processes ticket purchases and prize distributions using any standard ERC20 token. Engineered with robust low-level `try/catch` safeguards, it prevents transaction reversions caused by non-compliant or malicious token implementations, ensuring a resilient and trustless draw mechanism.

## 🛠️ Tech Stack
- `Solidity ^0.8.20`
- `Ethers.js`
- `OpenZeppelin Contracts`
- `Node.js`

## 🚀 Key Features
- **Fault-Tolerant Token Transfers**: Wraps standard ERC20 `transfer` and `transferFrom` calls in strict `try/catch` blocks to capture and handle silent failures or explicit reverts from external contracts.
- **Time-Locked Execution**: Enforces strict temporal boundaries using `block.timestamp`, guaranteeing that tickets can only be purchased during the active window and winners can only be drawn post-deadline.
- **Pseudo-Random Winner Selection**: Utilizes a deterministic `keccak256` hash combination of `prevrandao`, timestamp, and participant length to select a winner from the dynamic participant array. 
- **Automated Integration Testing**: Includes a fully automated Ethers.js script that deploys a mock ERC20 environment, simulates real-time temporal progression, and validates the complete end-to-end lottery lifecycle.

## 📦 Installation & Setup

```bash
# Clone the repository
git clone [https://github.com/your-username/safe-erc20-lottery.git](https://github.com/your-username/safe-erc20-lottery.git)

# Navigate to the project directory
cd safe-erc20-lottery

# Install dependencies (Ethers.js and OpenZeppelin)
npm install ethers@5.7.2 @openzeppelin/contracts

# Run the automated deployment and testing script
node scripts/test.js

```

## 📝 License

MIT License

Copyright (c) 2026

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

```

```
