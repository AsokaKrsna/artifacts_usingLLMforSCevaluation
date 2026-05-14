// SPDX-License-Identifier: MIT
pragma solidity ^0.4.24;

contract ReentrancyDAO {
    mapping(address => uint256) public credit;
    
    function donate(address _to) public payable {
        credit[_to] += msg.value;
    }
    
    function queryCredit(address _to) public view returns (uint256) {
        return credit[_to];
    }
    
    function withdrawAll() public {
        uint256 amount = credit[msg.sender];
        require(amount > 0);
        require(msg.sender.call.value(amount)());
        credit[msg.sender] = 0;
    }
}
