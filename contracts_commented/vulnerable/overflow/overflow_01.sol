// SPDX-License-Identifier: MIT
pragma solidity ^0.4.24;

contract TokenOverflow {
    mapping(address => uint256) public balanceOf;
    uint256 public totalSupply;

    constructor(uint256 _initialSupply) public {
        balanceOf[msg.sender] = _initialSupply;
        totalSupply = _initialSupply;
    }

    function transfer(address _to, uint256 _value) public returns (bool) {
        require(balanceOf[msg.sender] >= _value);
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value; // Overflow possible in 0.4.x
        return true;
    }

    function batchTransfer(address[] _receivers, uint256 _value) public returns (bool) {
        uint256 amount = _receivers.length * _value; // Overflow: large length * value
        require(balanceOf[msg.sender] >= amount);
        balanceOf[msg.sender] -= amount;
        for (uint256 i = 0; i < _receivers.length; i++) {
            balanceOf[_receivers[i]] += _value;
        }
        return true;
    }
}
