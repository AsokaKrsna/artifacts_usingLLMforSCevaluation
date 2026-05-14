// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FrontRunnable {
    bytes32 public solutionHash;
    address public winner;
    uint256 public reward;
    bool public solved;

    constructor(bytes32 _solutionHash) payable {
        solutionHash = _solutionHash;
        reward = msg.value;
    }

    // BUG: Solution is visible in mempool before mining
    // Attacker can see the solution and submit with higher gas
    function solve(string memory _solution) public {
        require(!solved, "Already solved");
        require(keccak256(abi.encodePacked(_solution)) == solutionHash, "Wrong");
        
        solved = true;
        winner = msg.sender;
        (bool sent, ) = payable(msg.sender).call{value: reward}("");
        require(sent, "Failed");
    }
}
