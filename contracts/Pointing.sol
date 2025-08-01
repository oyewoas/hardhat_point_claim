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

interface IPointing {
    function getPoints(address _userAddress) external view returns(uint256);
}

contract Pointing {
    mapping(address userAddress => uint256 point) public userPoints;

    function addPoint() public {
        userPoints[msg.sender]++;
    }
    
    function getPoints(address _userAddress) public view returns(uint256) {
        return userPoints[_userAddress];
    }

}