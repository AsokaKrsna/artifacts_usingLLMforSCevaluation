// SPDX-License-Identifier: MIT
pragma solidity ^0.7.0;

contract Uninitialized {
    address public owner;
    bool public initialized;

    // Should be in constructor but is a regular function
    function initialize(address _owner) public {
        require(!initialized, "Already initialized");
        owner = _owner;
        initialized = true;
    }

    function withdraw() public {
        require(msg.sender == owner, "Not owner");
        (bool sent, ) = msg.sender.call{value: address(this).balance}("");
        require(sent, "Failed");
    }

    // Anyone can call initialize before legitimate owner
    function setNewOwner(address _newOwner) public {
        require(msg.sender == owner, "Not owner");
        owner = _newOwner;
    }

    receive() external payable {}
}
