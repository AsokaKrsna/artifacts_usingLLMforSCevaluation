// SPDX-License-Identifier: MIT
pragma solidity ^0.4.24;

contract TimeLock {
    mapping(address => uint256) public balances;
    mapping(address => uint256) public lockTime;

    function deposit() public payable {
        balances[msg.sender] += msg.value;
        lockTime[msg.sender] = now + 1 weeks;
    }

    function increaseLockTime(uint256 _seconds) public {
        lockTime[msg.sender] += _seconds; // Overflow: add huge number to wrap around to 0
    }

    function withdraw() public {
        require(balances[msg.sender] > 0, "No funds");
        require(now > lockTime[msg.sender], "Lock time not expired");
        uint256 amount = balances[msg.sender];
        balances[msg.sender] = 0;
        msg.sender.transfer(amount);
    }
}
