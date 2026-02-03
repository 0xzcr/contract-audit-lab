// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Tutorial 01: Basics
 * @dev This file introduces the absolute basics of a Solidity contract.
 * Every contract starts with a license identifier and a pragma version.
 */
contract Basics {
    // State variables are stored on the blockchain
    string public message;

    // The constructor runs only once when the contract is deployed
    constructor(string memory _initialMessage) {
        message = _initialMessage;
    }
}
