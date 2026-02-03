// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Tutorial 08: Payable
 * @dev Handling Ether transactions in Solidity.
 */
contract Payable {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    // 'payable' allows a function to receive Ether
    function deposit() public payable {}

    // Function to check the balance of the contract
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Function to withdraw all funds (only by the owner)
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");

        uint256 amount = address(this).balance;
        (bool success, ) = owner.call{value: amount}("");
        require(success, "Withdrawal failed");
    }

    // Special functions to receive Ether directly
    receive() external payable {} // Called when Ether is sent without data
    fallback() external payable {} // Called when no other function matches
}
