// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;

contract BasicToken {
    mapping(address => uint256) public balances;

    constructor() public {
        balances[msg.sender] = 1000;
    }

    function transfer(address _to, uint256 _amount) public {
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
    }
}
