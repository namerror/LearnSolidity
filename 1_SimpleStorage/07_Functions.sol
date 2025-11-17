// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 < 0.9.0;

contract SimpleStorage {

    uint256 public favNum; // public makes this variable visible and automatically generates a getter

    // send a transaction and store the value
    function store(uint256 _favNum) public {
        favNum = _favNum;
    }

    /* view and pure functions will not initiate transactions but rather make calls */

    // view keyword is used when reading value without altering its state
    function retrieve() public view returns(uint256) {
        return favNum;
    } 

    // pure prohibits any reading from the state or storage
    function retrieveSeven() public pure returns(uint256) {
        return 7;
    }
}