// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Tutorial 06: Modifiers and Errors
 * @dev Introducing access control with modifiers and efficient error handling.
 */
contract ModifiersAndErrors {
    address public owner;
    bool public isPaused;

    // Custom errors are cheaper than require(condition, "error message")
    error NotOwner();
    error ContractPaused();

    constructor() {
        owner = msg.sender;
    }

    // A modifier to restrict access to the owner
    modifier onlyOwner() {
        if (msg.sender != owner) {
            revert NotOwner();
        }
        _; // This underscore tells Solidity where to execute the function body
    }

    function pause() public onlyOwner {
        isPaused = true;
    }

    function unpause() public onlyOwner {
        isPaused = false;
    }

    // Using the modifier to protect a function
    function sensitiveAction() public onlyOwner {
        if (isPaused) {
            revert ContractPaused();
        }
        // ... execute action ...
    }
}
