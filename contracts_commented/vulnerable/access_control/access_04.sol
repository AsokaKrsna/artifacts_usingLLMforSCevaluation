// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VisibilityIssue {
    address public owner;
    uint256 public price;
    mapping(address => uint256) public balances;

    constructor() {
        owner = msg.sender;
        price = 1 ether;
    }

    // Function should be internal but is public
    function _setPrice(uint256 _newPrice) public {
        price = _newPrice;
    }

    // Missing onlyOwner modifier
    function mint(address _to, uint256 _amount) public {
        balances[_to] += _amount;
    }

    function buy() public payable {
        require(msg.value >= price, "Not enough");
        balances[msg.sender] += 1;
    }
}
