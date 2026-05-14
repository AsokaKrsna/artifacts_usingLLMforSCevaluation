// SPDX-License-Identifier: MIT
pragma solidity ^0.4.24;

contract BalanceManager {
    mapping(address => uint256) public balances;
    
    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 _amount) public {
        require(balances[msg.sender] - _amount >= 0);
        balances[msg.sender] -= _amount;
        msg.sender.transfer(_amount);
    }
    
    function multiplyBalance(uint256 _factor) public {
        balances[msg.sender] *= _factor;
    }
}
