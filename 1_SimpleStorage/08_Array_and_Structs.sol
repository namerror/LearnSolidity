// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 < 0.9.0;

struct Person {
    uint256 my_fav_num;
    string name;
}

contract SimpleStorage {
    Person[] public list_of_people; // this is a dynamic array - flexible size
    Person[3] public list_of_3_people; // this is a static array of fixed size

    // memory keyword specifies that the variable only exists during execution - lower gas than "storage"
    function add_person(string memory _name, uint256 _fav_num) public {
        list_of_people.push(Person(_fav_num, _name)); // adding a person to the list
    }
}