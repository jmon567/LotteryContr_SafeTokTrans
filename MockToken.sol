// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract MockToken is ERC20 {
    constructor() ERC20("LotteryToken", "LTK") {
        // Mint 10,000 tokens to the deployer's address
        _mint(msg.sender, 10000 * 10 ** decimals());
    }

    // Allow anyone to mint tokens for testing purposes
    function mint(address to, uint256 amount) public {
        _mint(to, amount);
    }
}