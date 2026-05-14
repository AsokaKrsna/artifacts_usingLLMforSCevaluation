// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SafeVoting {
    struct Proposal {
        string description;
        uint256 voteCount;
    }

    address public chairperson;
    mapping(address => bool) public hasVoted;
    mapping(address => bool) public voters;
    Proposal[] public proposals;

    modifier onlyChairperson() {
        require(msg.sender == chairperson, "Not chairperson");
        _;
    }

    constructor(string[] memory _proposalNames) {
        chairperson = msg.sender;
        voters[chairperson] = true;

        for (uint i = 0; i < _proposalNames.length; i++) {
            proposals.push(Proposal({
                description: _proposalNames[i],
                voteCount: 0
            }));
        }
    }

    function grantVotingRight(address _voter) public onlyChairperson {
        require(!hasVoted[_voter], "Already voted");
        voters[_voter] = true;
    }

    function vote(uint _proposal) public {
        require(voters[msg.sender], "No voting right");
        require(!hasVoted[msg.sender], "Already voted");
        require(_proposal < proposals.length, "Invalid proposal");

        hasVoted[msg.sender] = true;
        proposals[_proposal].voteCount += 1;
    }

    function winningProposal() public view returns (uint winningIndex) {
        uint winningCount = 0;
        for (uint i = 0; i < proposals.length; i++) {
            if (proposals[i].voteCount > winningCount) {
                winningCount = proposals[i].voteCount;
                winningIndex = i;
            }
        }
    }
}
