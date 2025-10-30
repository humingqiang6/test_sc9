// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PayableContract {
    address payable public owner;
    uint256 public totalBalance;

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function that allows the contract to receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        totalBalance += msg.value;
    }

    // Another payable function with additional functionality
    function payAndStore() public payable returns (uint256) {
        require(msg.value > 0, "Payment amount must be greater than 0");
        totalBalance += msg.value;
        
        // Store the sender's address and the amount sent
        payments[msg.sender] += msg.value;
        
        return totalBalance;
    }

    // Mapping to store individual payments
    mapping(address => uint256) public payments;

    // Function to withdraw funds (only owner)
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint256 amount = address(this).balance;
        totalBalance = 0;
        (bool success, ) = owner.call{value: amount}("");
        require(success, "Transfer failed");
    }

    // Function to get contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Fallback function to receive Ether
    fallback() external payable {
        totalBalance += msg.value;
    }

    // Receive function to handle direct Ether transfers
    receive() external payable {
        totalBalance += msg.value;
    }
}