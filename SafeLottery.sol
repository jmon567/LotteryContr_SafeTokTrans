// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @dev Minimal interface for the ERC20 token standard to allow token transfers.
 */
interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract SafeLottery {
    IERC20 public token;
    address[] public participants;
    uint256 public ticketPrice;
    uint256 public ticketPurchaseDeadline;

    // Emitted when a ticket is successfully bought
    event TicketPurchased(address indexed buyer);
    // Emitted when the winner is selected
    event WinnerSelected(address indexed winner, uint256 prizeAmount);

    /**
     * @dev Initializes the lottery contract.
     * @param _tokenAddress The address of the ERC20 token used for tickets.
     * @param _ticketPrice The cost of a single lottery ticket.
     * @param _durationInSeconds How long the lottery will remain open for purchases.
     */
    constructor(address _tokenAddress, uint256 _ticketPrice, uint256 _durationInSeconds) {
        require(_tokenAddress != address(0), "Invalid token address");
        token = IERC20(_tokenAddress);
        ticketPrice = _ticketPrice;
        ticketPurchaseDeadline = block.timestamp + _durationInSeconds;
    }

    /**
     * @dev Allows a user to buy a ticket by transferring tokens to the contract.
     * Safely handles the transfer using try/catch.
     */
    function buyTicket() external {
        require(block.timestamp <= ticketPurchaseDeadline, "Lottery ticket purchase deadline has passed");

        // The user must have approved this contract to spend 'ticketPrice' amount of tokens beforehand
        try token.transferFrom(msg.sender, address(this), ticketPrice) returns (bool success) {
            require(success, "Token transfer returned false");
            participants.push(msg.sender);
            emit TicketPurchased(msg.sender);
        } catch Error(string memory reason) {
            // Catches revert("Reason") from the token contract
            revert(string(abi.encodePacked("Token transfer reverted: ", reason)));
        } catch {
            // Catches failing asserts or reverts without a reason string
            revert("Token transfer reverted silently");
        }
    }

    /**
     * @dev Randomly selects a winner and transfers the prize pot.
     * Safely handles the payout using try/catch.
     */
    function selectWinner() external {
        require(block.timestamp > ticketPurchaseDeadline, "Lottery is still ongoing");
        require(participants.length > 0, "No participants in the lottery");

        // Pseudo-random index generation (Note: Not secure for production use)
        uint256 randomIndex = uint256(
            keccak256(abi.encodePacked(block.prevrandao, block.timestamp, participants.length))
        ) % participants.length;
        
        address winner = participants[randomIndex];
        uint256 prizeAmount = token.balanceOf(address(this));

        // Attempt to safely transfer the entire token balance to the winner
        try token.transfer(winner, prizeAmount) returns (bool success) {
            require(success, "Prize transfer returned false");
            
            // Clear the participants array to reset the lottery state (optional based on your design)
            delete participants;
            
            emit WinnerSelected(winner, prizeAmount);
        } catch Error(string memory reason) {
            revert(string(abi.encodePacked("Prize transfer reverted: ", reason)));
        } catch {
            revert("Prize transfer reverted silently");
        }
    }

    /**
     * @dev Returns the array of participants.
     */
    function getParticipants() public view returns (address[] memory) {
        return participants;
    }
}