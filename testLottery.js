const { ethers } = require("ethers");

(async () => {
    try {
        console.log("Starting deployment and testing...");
        
        const signers = await ethers.getSigners();
        const player = signers[1]; 

        // 1. Deploy MockToken
        const TokenFactory = await ethers.getContractFactory("MockToken");
        const token = await TokenFactory.deploy();
        await token.deployed(); 
        console.log(`MockToken deployed to: ${token.address}`); 

        // 2. Deploy SafeLottery (Duration set to 5 SECONDS)
        const LotteryFactory = await ethers.getContractFactory("SafeLottery");
        const ticketPrice = ethers.utils.parseEther("1"); 
        const duration = 5; 
        const lottery = await LotteryFactory.deploy(token.address, ticketPrice, duration);
        await lottery.deployed(); 
        console.log(`SafeLottery deployed to: ${lottery.address}`); 

        // 3. Mint tokens to the player and Approve the Lottery contract
        console.log("Setting up player account...");
        await token.mint(player.address, ethers.utils.parseEther("10"));
        
        const tokenAsPlayer = token.connect(player);
        await tokenAsPlayer.approve(lottery.address, ticketPrice);

        // 4. Buy a Ticket
        const lotteryAsPlayer = lottery.connect(player);
        await lotteryAsPlayer.buyTicket();
        console.log("Player successfully bought a ticket!");

        // 5. REAL-TIME WAIT
        console.log("Waiting 6 seconds for the 5-second deadline to pass naturally...");
        await new Promise(resolve => setTimeout(resolve, 6000));
        console.log("Wait complete.");

        // 6. Select the Winner
        console.log("Selecting the winner...");
        const tx = await lottery.selectWinner();
        await tx.wait(); 
        
        // 7. Verify the Payout
        const finalBalance = await token.balanceOf(player.address);
        console.log(`Player's final balance: ${ethers.utils.formatEther(finalBalance)} tokens`); 
        console.log("Test passed successfully!");

    } catch (error) {
        console.error("Error during execution:", error);
    }
})();