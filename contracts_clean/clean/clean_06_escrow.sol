// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Escrow {
    address public buyer;
    address public seller;
    address public arbiter;
    uint256 public amount;
    bool public isReleased;
    bool public isRefunded;

    modifier onlyArbiter() {
        require(msg.sender == arbiter, "Not arbiter");
        _;
    }

    constructor(address _seller, address _arbiter) payable {
        buyer = msg.sender;
        seller = _seller;
        arbiter = _arbiter;
        amount = msg.value;
    }

    function release() public onlyArbiter {
        require(!isReleased && !isRefunded, "Already settled");
        isReleased = true;
        (bool sent, ) = payable(seller).call{value: amount}("");
        require(sent, "Transfer failed");
    }

    function refund() public onlyArbiter {
        require(!isReleased && !isRefunded, "Already settled");
        isRefunded = true;
        (bool sent, ) = payable(buyer).call{value: amount}("");
        require(sent, "Transfer failed");
    }
}
