# Blockchain-Based Password Vault - Deployment & Viva Guide

## Step-by-Step Deployment Instructions (Remix IDE)

### A. Deploy the Smart Contract
1. Open [Remix IDE](https://remix.ethereum.org/).
2. Create a new file named `PasswordVault.sol` and paste the Solidity code from this project.
3. Compile the contract using the Solidity Compiler tab.
4. Go to the "Deploy & Run Transactions" tab.
5. Select "Injected Web3" environment (connects to MetaMask).
6. Make sure MetaMask is set to a testnet (e.g., Goerli, Sepolia).
7. Deploy the contract. Copy the deployed contract address.

### B. Configure the Frontend
1. Open `index.html` in a text editor.
2. Replace `YOUR_CONTRACT_ADDRESS_HERE` with your deployed contract address.
3. Save the file and open it in your browser.
4. Connect MetaMask to the same testnet as the contract.

### C. Test the Application
1. Register with a password (do not use a real password).
2. Try logging in with the same and different passwords to see success/failure messages.

---

## Explanation Section (For Viva & Report)

### How It Works
- Users register by submitting a password. The frontend hashes the password using keccak256 (same as Solidity's hash function).
- Only the hash is sent to the smart contract and stored on the blockchain, mapped to the user's wallet address.
- For login, the user enters their password. The contract hashes the input and compares it to the stored hash.
- If the hashes match, the password is correct.

### Security Concepts
- **One-way Hashing:** Passwords are converted to hashes using keccak256. Hashes cannot be reversed to reveal the original password.
- **No Plain-Text Storage:** Neither the contract nor the frontend ever stores or transmits the actual password.
- **Immutable Storage:** Once stored on the blockchain, the hash cannot be changed or deleted.
- **Public Hashes:** Hashes are visible on the blockchain, but are irreversible and do not reveal the password.

### Why Not Store Real Passwords?
- Storing real passwords is insecure. If the blockchain is public, anyone could see them.
- Hashing ensures that even if someone sees the hash, they cannot get the original password.

---

## Advantages and Limitations

### Advantages
- Demonstrates secure password handling using blockchain.
- No real passwords are ever stored or transmitted.
- Uses standard cryptographic hash functions.
- Simple, transparent, and easy to understand for beginners.
- Works with MetaMask and Ethereum testnets.

### Limitations
- Hashes are public on the blockchain (but irreversible).
- No password reset or recovery mechanism.
- Not suitable for real-world password storage (for demo/education only).
- Vulnerable to brute-force attacks if users choose weak passwords.
- No advanced features like rate limiting, multi-factor authentication, or encryption.

---

**Note:**
This project is for educational/demo purposes only. Never use this approach for real password management in production systems. Public blockchains are transparent—hashes are visible, but cannot be reversed to reveal the original password.
