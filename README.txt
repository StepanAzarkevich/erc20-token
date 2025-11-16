# KEV Token (ERC-20)

Full-featured ERC-20 token implementation with complete standard functionality.

## Features
- ERC-20 Standard Compliance
- Transfer & Approval System
- DeFi Ready (transferFrom)
- Secure & Gas Optimized

## Functions
- `transfer(address to, uint256 amount)`
- `approve(address spender, uint256 amount)` 
- `transferFrom(address from, address to, uint256 amount)`
- `balanceOf(address account)`
- `allowance(address owner, address spender)`

## Deploy
```solidity
// 1 million tokens, 18 decimals
new MyToken();