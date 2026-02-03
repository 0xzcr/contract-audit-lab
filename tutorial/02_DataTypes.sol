// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Tutorial 02: Data Types
 * @dev Building on the Basics, we introduce common data types in Solidity.
 */
contract DataTypes {
    // 1. Boolean
    bool public isActive = true;

    // 2. Unsigned Integers (non-negative)
    uint256 public count = 100;

    // 3. Signed Integers (can be negative)
    int256 public temperature = -5;

    // 4. Address (specific to Ethereum)
    address public owner;

    // 5. String (dynamic size)
    string public name = "Solidity Learner";

    // 6. Bytes (fixed size or dynamic)
    bytes32 public hash;

    constructor() {
        // 'msg.sender' is a global variable representing the caller
        owner = msg.sender;
    }
}
