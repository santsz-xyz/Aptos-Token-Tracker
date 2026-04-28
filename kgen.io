import requests
import time

# ---------------------------------------------------------
# BOT CONFIGURATION
# ---------------------------------------------------------
# Using the default Aptos Mainnet REST API
APTOS_NODE_URL = "https://fullnode.mainnet.aptoslabs.com/v1"

# TODO: Enter the target Aptos wallet address you want to track
WALLET_ADDRESS = "0x_TARGET_WALLET_ADDRESS_HERE"

# The smart contract address (CoinType) of rKGEN on the Aptos network
# Ensure the format is correct: CreatorAddress::ModuleName::rKGEN
RKGEN_COIN_TYPE = "0x_CONTRACT_ADDRESS::rkgen::rKGEN" 

# Number of decimals for the rKGEN token (usually 8 on Aptos, adjust if different)
DECIMALS = 8 

def get_token_balance(wallet_address, coin_type):
    """
    Fetches the balance of a specific token from a wallet on the Aptos network.
    """
    url = f"{APTOS_NODE_URL}/accounts/{wallet_address}/resources"
    
    try:
        response = requests.get(url)
        if response.status_code == 200:
            resources = response.json()
            
            # In Aptos, token balances are stored in a resource named '0x1::coin::CoinStore<CoinType>'
            target_resource = f"0x1::coin::CoinStore<{coin_type}>"
            
            for resource in resources:
                if resource["type"] == target_resource:
                    # Extract the raw balance and divide by decimals for readability
                    raw_balance = int(resource["data"]["coin"]["value"])
                    return raw_balance / (10 ** DECIMALS)
            
            # If the resource is not found, it means the balance is 0
            return 0.0 
        else:
            print(f"❌ Failed to fetch data. Error code: {response.status_code}")
            return None
    except Exception as e:
        print(f"⚠️ Network/API connection error: {e}")
        return None

def main():
    print("=" * 50)
    print("🚀 Aptos On-Chain Tracker: rKGEN Token")
    print(f"Monitoring Wallet: {WALLET_ADDRESS[:6]}...{WALLET_ADDRESS[-4:]}")
    print("=" * 50)
    
    while True:
        balance = get_token_balance(WALLET_ADDRESS, RKGEN_COIN_TYPE)
        
        if balance is not None:
            current_time = time.strftime("%Y-%m-%d %H:%M:%S")
            print(f"[{current_time}] Current rKGEN Balance: {balance:,.2f}")
            
        # Wait for 60 seconds before checking again to avoid rate limits from the Aptos node
        time.sleep(60)

if __name__ == "__main__":
    main()
