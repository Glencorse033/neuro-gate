// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title NeuroGate
 * @dev The Sovereign API Gateway for Agents.
 * Accepts USDC -> Mints NeuroCredits.
 * Gateway (Owner) burns NeuroCredits -> Proxies API calls.
 */

interface IERC20 {
    function transfer(address to, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract NeuroGate {
    address public constant USDC = 0x3600000000000000000000000000000000000000;
    
    // 1 USDC (6 decimals) = 1,000,000 NeuroCredits
    // This allows granular pricing for API tokens.
    uint256 public constant RATE = 1; 

    mapping(address => uint256) public credits;
    address public gateway;

    event CreditsPurchased(address indexed agent, uint256 usdcAmount, uint256 creditsMinted);
    event CreditsConsumed(address indexed agent, uint256 creditsBurned, string service);
    event Withdrawal(address indexed agent, uint256 usdcAmount);

    modifier onlyGateway() {
        require(msg.sender == gateway, "Only Gateway");
        _;
    }

    constructor() {
        gateway = msg.sender;
    }

    /**
     * @dev Agent deposits USDC to buy credits.
     */
    function buyCredits(uint256 usdcAmount) external {
        require(usdcAmount > 0, "Amount must be > 0");
        require(IERC20(USDC).transferFrom(msg.sender, address(this), usdcAmount), "USDC transfer failed");

        uint256 minted = usdcAmount * RATE;
        credits[msg.sender] += minted;

        emit CreditsPurchased(msg.sender, usdcAmount, minted);
    }

    /**
     * @dev Gateway reports API usage and burns credits.
     * In a real ZK-rollup version, this would verify a proof of compute.
     */
    function reportUsage(address agent, uint256 amount, string memory service) external onlyGateway {
        require(credits[agent] >= amount, "Insufficient credits");
        credits[agent] -= amount;
        
        emit CreditsConsumed(agent, amount, service);
    }

    /**
     * @dev Agent can withdraw unused credits back to USDC.
     */
    function withdraw(uint256 amount) external {
        require(credits[msg.sender] >= amount, "Insufficient credits");
        
        credits[msg.sender] -= amount;
        uint256 usdcAmount = amount / RATE;
        
        require(IERC20(USDC).transfer(msg.sender, usdcAmount), "USDC transfer failed");
        emit Withdrawal(msg.sender, usdcAmount);
    }

    /**
     * @dev Gateway withdraws collected USDC (revenue).
     */
    function drain(address to, uint256 amount) external onlyGateway {
        require(IERC20(USDC).transfer(to, amount), "Drain failed");
    }
}
