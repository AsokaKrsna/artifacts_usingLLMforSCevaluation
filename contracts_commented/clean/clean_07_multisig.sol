// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MultiSigWallet {
    address[] public owners;
    uint256 public required;
    mapping(address => bool) public isOwner;

    struct Transaction {
        address to;
        uint256 value;
        bool executed;
        uint256 confirmations;
    }

    Transaction[] public transactions;
    mapping(uint256 => mapping(address => bool)) public isConfirmed;

    modifier onlyOwner() {
        require(isOwner[msg.sender], "Not owner");
        _;
    }

    constructor(address[] memory _owners, uint256 _required) {
        require(_owners.length > 0, "Need owners");
        require(_required > 0 && _required <= _owners.length, "Invalid required");

        for (uint i = 0; i < _owners.length; i++) {
            require(_owners[i] != address(0), "Invalid owner");
            require(!isOwner[_owners[i]], "Duplicate owner");
            isOwner[_owners[i]] = true;
            owners.push(_owners[i]);
        }
        required = _required;
    }

    function submitTransaction(address _to, uint256 _value) public onlyOwner {
        transactions.push(Transaction({
            to: _to,
            value: _value,
            executed: false,
            confirmations: 0
        }));
    }

    function confirmTransaction(uint256 _txIndex) public onlyOwner {
        require(_txIndex < transactions.length, "Invalid index");
        require(!transactions[_txIndex].executed, "Already executed");
        require(!isConfirmed[_txIndex][msg.sender], "Already confirmed");

        isConfirmed[_txIndex][msg.sender] = true;
        transactions[_txIndex].confirmations += 1;
    }

    function executeTransaction(uint256 _txIndex) public onlyOwner {
        require(_txIndex < transactions.length, "Invalid index");
        Transaction storage txn = transactions[_txIndex];
        require(!txn.executed, "Already executed");
        require(txn.confirmations >= required, "Not enough confirmations");

        txn.executed = true;
        (bool success, ) = payable(txn.to).call{value: txn.value}("");
        require(success, "Tx failed");
    }

    receive() external payable {}
}
