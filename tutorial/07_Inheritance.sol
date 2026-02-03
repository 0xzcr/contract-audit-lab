// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Tutorial 07: Inheritance
 * @dev Introducing contract inheritance and function overriding.
 */
contract Base {
    string public name = "Base";

    // 'virtual' allows a function to be overridden by a child contract
    function getValue() public view virtual returns (string memory) {
        return name;
    }
}

// 'is' keyword denotes inheritance
contract Inherited is Base {
    // 'override' indicates we are changing the implementation of a parent function
    function getValue() public view override returns (string memory) {
        return "I am the child contract";
    }
}
