// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStorage {
    struct Record {
        string data;
        uint256 timestamp;
        address creator;
    }

    mapping(uint256 => Record) public records;
    uint256 public recordCount;
    address public admin;

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    constructor() {
        admin = msg.sender;
    }

    function createRecord(string memory _data) public returns (uint256) {
        uint256 id = recordCount;
        records[id] = Record({
            data: _data,
            timestamp: block.timestamp,
            creator: msg.sender
        });
        recordCount++;
        return id;
    }

    function getRecord(uint256 _id) public view returns (string memory, uint256, address) {
        require(_id < recordCount, "Invalid ID");
        Record storage r = records[_id];
        return (r.data, r.timestamp, r.creator);
    }

    function transferAdmin(address _newAdmin) public onlyAdmin {
        require(_newAdmin != address(0), "Zero address");
        admin = _newAdmin;
    }
}
