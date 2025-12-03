// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 < 0.9.0;

// for strings we must specify calldata (read-only) or memory (read-write)

struct Person {
    string name;
}

contract MyContract {
    uint256 num; // this is a storage variable - persistent on blockchain
    Person me;

    function changeName(string calldata new_name, string memory old_name) public {
        old_name = me.name;
        me.name = new_name;
    }
}