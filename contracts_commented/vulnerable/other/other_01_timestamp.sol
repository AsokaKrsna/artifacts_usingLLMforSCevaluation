// SPDX-License-Identifier: MIT
pragma solidity ^0.7.0;

contract TimestampLottery {
    address public lastWinner;
    uint256 public jackpot;

    function play() public payable {
        require(msg.value >= 0.1 ether, "Min bet 0.1 ETH");
        jackpot += msg.value;

        // BUG: block.timestamp is manipulable by miners
        if (block.timestamp % 7 == 0) {
            lastWinner = msg.sender;
            (bool sent, ) = msg.sender.call{value: jackpot}("");
            require(sent, "Send failed");
            jackpot = 0;
        }
    }
}
