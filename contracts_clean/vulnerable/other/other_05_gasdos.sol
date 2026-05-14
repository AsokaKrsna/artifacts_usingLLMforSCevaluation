// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SharedPool {
    address[] public participants;
    mapping(address => uint256) public shares;

    function register() public payable {
        require(msg.value >= 0.01 ether, "Min 0.01 ETH");
        participants.push(msg.sender);
        shares[msg.sender] += msg.value;
    }

    function distributeRewards() public {
        uint256 totalReward = address(this).balance;
        uint256 totalShares = 0;
        
        for (uint i = 0; i < participants.length; i++) {
            totalShares += shares[participants[i]];
        }
        
        for (uint i = 0; i < participants.length; i++) {
            uint256 reward = (totalReward * shares[participants[i]]) / totalShares;
            (bool sent, ) = payable(participants[i]).call{value: reward}("");
            require(sent, "Failed");
        }
    }
}
