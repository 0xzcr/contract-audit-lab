// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Tutorial 04: Mappings and Structs
 * @dev Introducing complex data structures for more realistic applications.
 */
contract MappingsAndStructs {
    // 1. Struct: Define a custom data type
    struct User {
        string name;
        uint256 age;
        bool isRegistered;
    }

    // 2. Mapping: Key-Value store (like a Hash Map)
    // Maps an address to a User struct
    mapping(address => User) public users;

    // Function to register a user
    function register(string memory _name, uint256 _age) public {
        // Create a new User struct and store it in the mapping
        users[msg.sender] = User({name: _name, age: _age, isRegistered: true});
    }

    // Function to check if a user is registered
    function checkIfRegistered(address _user) public view returns (bool) {
        return users[_user].isRegistered;
    }
}
