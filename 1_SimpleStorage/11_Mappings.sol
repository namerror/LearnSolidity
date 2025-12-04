// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 < 0.9.0;

// Mapping avoids costly iterations through lists, it works like Hashmap
// In the previous example 1.08 we used an array of struct to represent people and their favNum, we can also use mappings to achieve this

contract MyContract {
    mapping (string => uint8) public nameToAge; // this maps name to age directly

    function addPerson(string memory _name, uint8 _age) public {
        nameToAge[_name] = _age;
    }
}
