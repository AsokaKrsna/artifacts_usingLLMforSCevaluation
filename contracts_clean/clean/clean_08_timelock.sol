// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TimeLockVault {
    mapping(address => uint256) public balances;
    mapping(address => uint256) public unlockTime;

    event Deposited(address indexed user, uint256 amount, uint256 unlockTime);
    event Withdrawn(address indexed user, uint256 amount);

    function deposit(uint256 _lockDuration) public payable {
        require(msg.value > 0, "Send ETH");
        require(_lockDuration > 0, "Lock duration must be positive");
        require(_lockDuration <= 365 days, "Max lock 1 year");

        balances[msg.sender] += msg.value;
        uint256 newUnlockTime = block.timestamp + _lockDuration;
        if (newUnlockTime > unlockTime[msg.sender]) {
            unlockTime[msg.sender] = newUnlockTime;
        }
        emit Deposited(msg.sender, msg.value, unlockTime[msg.sender]);
    }

    function withdraw() public {
        require(balances[msg.sender] > 0, "No balance");
        require(block.timestamp >= unlockTime[msg.sender], "Still locked");

        uint256 amount = balances[msg.sender];
        balances[msg.sender] = 0;
        unlockTime[msg.sender] = 0;

        (bool sent, ) = payable(msg.sender).call{value: amount}("");
        require(sent, "Failed");
        emit Withdrawn(msg.sender, amount);
    }
}
