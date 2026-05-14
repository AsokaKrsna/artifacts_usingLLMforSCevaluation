// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ModernVault {
    mapping(address => uint256) public balances;
    bool private locked;

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw() public {
        require(!locked, "No re-entrancy");
        uint256 amount = balances[msg.sender];
        require(amount > 0, "No funds");
        
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
        
        locked = true;
        balances[msg.sender] = 0;
        locked = false;
    }
}
