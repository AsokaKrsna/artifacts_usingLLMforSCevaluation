// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;

contract ProxyContract {
    address public owner;
    uint256 public num;

    constructor() public {
        owner = msg.sender;
    }

    function setNum(address _lib, uint256 _num) public {
        (bool success, ) = _lib.delegatecall(
            abi.encodeWithSignature("setNum(uint256)", _num)
        );
        require(success, "Delegatecall failed");
    }
}

contract HelperLib {
    address public owner;
    uint256 public num;

    function setNum(uint256 _num) public {
        owner = msg.sender;
    }
}
