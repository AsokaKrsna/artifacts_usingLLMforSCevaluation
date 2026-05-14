// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract OwnerWallet {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function transfer(address payable _to, uint256 _amount) public {
        require(tx.origin == owner, "Not owner");
        (bool sent, ) = _to.call{value: _amount}("");
        require(sent, "Failed");
    }

    receive() external payable {}
}
