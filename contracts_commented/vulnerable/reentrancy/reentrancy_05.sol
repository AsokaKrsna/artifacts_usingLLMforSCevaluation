// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ReentrancyModern {
    mapping(address => uint256) public balances;
    bool private locked;

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    // Developer attempted a lock but implemented it incorrectly
    function withdraw() public {
        require(!locked, "No re-entrancy");
        // BUG: lock is set AFTER the external call
        uint256 amount = balances[msg.sender];
        require(amount > 0, "No funds");
        
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
        
        locked = true;
        balances[msg.sender] = 0;
        locked = false;
    }
}
