# Aptos On-Chain Token Tracker 


A lightweight, real-time Python script designed to track specific token balances (like rKGEN) directly from the Aptos blockchain using the official REST API. 

## Features
- **Direct On-Chain Queries:** Fetches data straight from the Aptos Mainnet node.
- **Resource Parsing:** Specifically targets the `CoinStore` resource to extract accurate token metrics.
- **Automated Monitoring:** Runs continuously with a built-in delay to respect API rate limits.

Perfect for on-chain researchers and analysts looking to monitor whale wallets or specific smart contract activities without relying on third-party aggregators.
