// SPDX-License-Identifier: MIT
pragma solidity ^0.7.0;

contract CrossFunctionReentrancy {
    mapping(address => uint256) public balances;
    mapping(address => bool) public hasWithdrawn;

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function transfer(address _to, uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient");
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
    }

    function withdraw() public {
        uint256 bal = balances[msg.sender];
        require(bal > 0, "Nothing to withdraw");
        
        (bool success, ) = msg.sender.call{value: bal}("");
        require(success, "Transfer failed");
        
        balances[msg.sender] = 0;
    }
}
