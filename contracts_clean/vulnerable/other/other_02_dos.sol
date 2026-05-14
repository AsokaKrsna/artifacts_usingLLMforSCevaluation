// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleAuction {
    address public highestBidder;
    uint256 public highestBid;

    function bid() public payable {
        require(msg.value > highestBid, "Bid not high enough");

        if (highestBidder != address(0)) {
            (bool sent, ) = payable(highestBidder).call{value: highestBid}("");
            require(sent, "Refund failed");
        }

        highestBidder = msg.sender;
        highestBid = msg.value;
    }
}
