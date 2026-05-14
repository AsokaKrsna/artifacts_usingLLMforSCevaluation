// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DoSAuction {
    address public highestBidder;
    uint256 public highestBid;

    function bid() public payable {
        require(msg.value > highestBid, "Bid not high enough");

        // BUG: if previous bidder is a contract that reverts, nobody can bid
        if (highestBidder != address(0)) {
            (bool sent, ) = payable(highestBidder).call{value: highestBid}("");
            require(sent, "Refund failed"); // DoS if this reverts
        }

        highestBidder = msg.sender;
        highestBid = msg.value;
    }
}
