// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;
/**
🧪 Classwork Assignment: Point & Claim System (Smart Contract Interaction)

🧾 Objective:

You are to write two smart contracts that interact with each other. The goal is to implement a simple points system and a prize-claiming contract based on the user’s points.

⸻

📄 Contract 1: PointingContract

This contract is responsible for:
    •    Storing how many points each user has.
    •    Providing a way to:
    
Add a point to the caller.
View how many points a user has.

Requirements:
    •    A mapping to store points for each address.
    •    A function addPoint() that increases the caller’s point by 1.
    •    A function getPoints(address user) that returns how many points a user has.

⸻

📄 Contract 2: PrizeClaimContract

This contract is responsible for:
    •    Reading a user’s point balance from the PointingContract.
    •    Allowing users to claim a simple prize only if they have 50 points or more.

Requirements:
    •    Must interact with the PointingContract using an interface.
    •    Must have a function claimPrize() that:
    
Calls getPoints(msg.sender) from the PointingContract.
Checks if the user has at least 50 points.
If so, returns a confirmation message like "You have claimed your prize!".
Otherwise, reverts with a message like "Not enough points to claim prize.".
 */
import {IPointing} from "./Pointing.sol";

contract PrizeClaim {
    IPointing public pointing;
    uint256 public constant PRIZE = 0.01 ether;

    mapping(address userAddress => bool claimedPrize) public claimedUsers;

    event PrizeClaimed(address indexed user, uint256 amount, string message);
    event EtherReceived(address indexed sender, uint256 amount, string message);

    constructor(address _pointingContractAddress) payable {
        pointing = IPointing(_pointingContractAddress);
    }

    function claimPrize() external {
        uint256 points = pointing.getPoints(msg.sender);
        require(points >= 50, "Not enough points to claim prize");
        require(
            address(this).balance >= PRIZE,
            "Insufficient contract balance"
        );
        require(!claimedUsers[msg.sender], "Prize already claimed");
        emit PrizeClaimed(msg.sender, PRIZE, "You have claimed your prize!");
        payable(msg.sender).transfer(PRIZE);
        claimedUsers[msg.sender] = true;
    }

    // View helper
    function getPoints(address _user) external view returns (uint256) {
        return pointing.getPoints(_user);
    }

    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
    // Function to fund the contract (optional for testing)
    receive() external payable {
        emit EtherReceived(msg.sender, msg.value, "Received ether");
    }
    fallback() external payable {
        emit EtherReceived(msg.sender, msg.value, "Fallback ether received");
    }
}
