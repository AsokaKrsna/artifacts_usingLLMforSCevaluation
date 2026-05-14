// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;

contract EtherStore {
    mapping(address => uint256) public balances;
    
    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function withdrawAll() public {
        uint256 bal = balances[msg.sender];
        require(bal > 0, "No balance");
        
        (bool sent, ) = msg.sender.call{value: bal}("");
        require(sent, "Send failed");
        
        balances[msg.sender] = 0;
    }
}
