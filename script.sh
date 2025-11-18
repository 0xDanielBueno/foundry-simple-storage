##########################################################################################
########################################## Anvil #########################################
##########################################################################################

forge create SimpleStorage \
    --rpc-url http://127.0.0.1:8545 \
    --broadcast \
    --interactive

forge create SimpleStorage \
    --broadcast \
    --interactive

forge script script/DeploySimpleStorage.s.sol

forge script script/DeploySimpleStorage.s.sol \
    --rpc-url http://127.0.0.1:8545 \
    --account defaultkey \
    --broadcast

cast wallet import defaultkey --interactive

forge script script/DeploySimpleStorage.s.sol \
    --rpc-url http://127.0.0.1:8545 \
    --account defaultkey \
    --broadcast \
    -vvvvv

cast wallet list

cast send $CONTRACT_ADDRESS \
    "store(uint256)" 999 \
    --rpc-url http://127.0.0.1:8545 \
    --account defaultkey

cast call $CONTRACT_ADDRESS \
    "retrieve()"

cast --to-base 0x00000000000000000000000000000000000000000000000000000000000003e7 dec

##########################################################################################
#################################### SEPOLIA TESTNET #####################################
##########################################################################################

forge script script/DeploySimpleStorage.s.sol \
    --rpc-url $SEPOLIA_RPC_URL \
    --account ethsepoliakey \
    --broadcast \
    -vvvv

cast send $CONTRACT_ADDRESS \
    "store(uint256)" 999 \
    --rpc-url $SEPOLIA_RPC_URL \
    --account ethsepoliakey

cast call $CONTRACT_ADDRESS \
    "retrieve()" \
    --rpc-url $SEPOLIA_RPC_URL

##########################################################################################
###################################### Anvil ZKSYNC ######################################
##########################################################################################

forge create src/SimpleStorage.sol:SimpleStorage \
    --rpc-url http://127.0.0.1:8011 \
    --account zksynclocalkey \
    --broadcast \
    --zksync \
    -vvvvv

forge script script/DeploySimpleStorage.s.sol \
    --rpc-url http://127.0.0.1:8011 \
    --account zksynclocalkey \
    --broadcast \
    --zksync \
    -vvvvv

cast send $CONTRACT_ADDRESS \
    "store(uint256)" 999 \
    --rpc-url http://127.0.0.1:8011 \
    --account zksynclocalkey \
    --zksync

cast call $CONTRACT_ADDRESS \
    "retrieve()" \
    --rpc-url http://127.0.0.1:8011 \
    --zksync

##########################################################################################
##################################### Sepolia ZKSYNC #####################################
##########################################################################################

forge script script/DeploySimpleStorage.s.sol \
    --rpc-url $ZKSYNC_SEPOLIA_RPC_URL \
    --account zksyncsepoliakey \
    --verifier zksync \
    --verifier-url https://explorer.sepolia.era.zksync.dev/contract_verification \
    --zksync \
    --broadcast \
    -vvvvv

forge verify-contract \
    --rpc-url $ZKSYNC_SEPOLIA_RPC_URL \
    --verifier zksync \
    --verifier-url https://explorer.sepolia.era.zksync.dev/contract_verification \
    --zksync $CONTRACT_ADDRESS

cast send $CONTRACT_ADDRESS \
    "store(uint256)" 999 \
    --rpc-url $ZKSYNC_SEPOLIA_RPC_URL \
    --account zksyncsepoliakey \
    --zksync

cast call $CONTRACT_ADDRESS \
    "retrieve()" \
    --rpc-url $ZKSYNC_SEPOLIA_RPC_URL \
    --zksync
