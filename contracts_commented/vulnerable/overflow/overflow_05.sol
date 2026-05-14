// SPDX-License-Identifier: MIT
pragma solidity ^0.7.0;

contract RewardCalculator {
    mapping(address => uint256) public rewards;
    mapping(address => uint256) public stakingTime;
    
    uint256 public rewardRate = 100;

    function stake() public payable {
        stakingTime[msg.sender] = block.timestamp;
    }

    function calculateReward(address _user) public view returns (uint256) {
        uint256 duration = block.timestamp - stakingTime[_user];
        // Overflow: duration * rewardRate * msg.value can overflow
        return duration * rewardRate * rewards[_user];
    }

    function claimReward() public {
        uint256 reward = calculateReward(msg.sender);
        rewards[msg.sender] = 0;
        // Unchecked arithmetic in 0.7.x
        (bool sent, ) = msg.sender.call{value: reward}("");
        require(sent, "Failed");
    }
}
