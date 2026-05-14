// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;

contract UnprotectedWallet {
    address public owner;
    
    constructor() public {
        owner = msg.sender;
    }

    // Missing access control!
    function changeOwner(address _newOwner) public {
        owner = _newOwner;
    }

    function withdraw() public {
        require(msg.sender == owner, "Not owner");
        msg.sender.transfer(address(this).balance);
    }

    receive() external payable {}
}
