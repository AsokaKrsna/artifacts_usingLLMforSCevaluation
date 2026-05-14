// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract TxOriginPhishing {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function transfer(address payable _to, uint256 _amount) public {
        // BUG: tx.origin instead of msg.sender
        require(tx.origin == owner, "Not owner");
        (bool sent, ) = _to.call{value: _amount}("");
        require(sent, "Failed");
    }

    receive() external payable {}
}
