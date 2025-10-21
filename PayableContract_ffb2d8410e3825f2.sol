// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PayableContract {
    address payable public owner;
    uint256 public contractBalance;

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function to receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        contractBalance += msg.value;
    }

    // Function to withdraw funds
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint256 amount = contractBalance;
        contractBalance = 0;
        owner.transfer(amount);
    }

    // Function to get balance of the contract
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Fallback function to receive Ether
    fallback() external payable {
        contractBalance += msg.value;
    }

    // Receive function to receive Ether
    receive() external payable {
        contractBalance += msg.value;
    }
}