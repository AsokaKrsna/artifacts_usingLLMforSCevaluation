// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PaymentSplitter {
    address[] public payees;
    mapping(address => uint256) public shares;
    mapping(address => uint256) public released;
    uint256 public totalShares;
    uint256 public totalReleased;

    constructor(address[] memory _payees, uint256[] memory _shares) payable {
        require(_payees.length == _shares.length, "Mismatch");
        require(_payees.length > 0, "No payees");

        for (uint i = 0; i < _payees.length; i++) {
            require(_payees[i] != address(0), "Zero address");
            require(_shares[i] > 0, "Zero shares");
            require(shares[_payees[i]] == 0, "Duplicate");

            payees.push(_payees[i]);
            shares[_payees[i]] = _shares[i];
            totalShares += _shares[i];
        }
    }

    function release(address payable _account) public {
        require(shares[_account] > 0, "No shares");
        uint256 totalReceived = address(this).balance + totalReleased;
        uint256 payment = (totalReceived * shares[_account]) / totalShares - released[_account];
        require(payment > 0, "Nothing to release");

        released[_account] += payment;
        totalReleased += payment;

        (bool sent, ) = _account.call{value: payment}("");
        require(sent, "Transfer failed");
    }

    receive() external payable {}
}
