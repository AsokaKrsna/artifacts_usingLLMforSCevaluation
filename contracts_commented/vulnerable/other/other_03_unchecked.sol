// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;

contract UncheckedSend {
    mapping(address => uint256) public balances;

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function withdrawAll() public {
        uint256 bal = balances[msg.sender];
        require(bal > 0, "No balance");
        balances[msg.sender] = 0;
        
        // BUG: return value of send is not checked
        // send returns false on failure but does not revert
        msg.sender.send(bal);
    }

    function batchPayout(address payable[] memory _users, uint256[] memory _amounts) public {
        for (uint i = 0; i < _users.length; i++) {
            // BUG: unchecked low-level call
            _users[i].call{value: _amounts[i]}("");
        }
    }
}
