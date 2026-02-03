// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Tutorial 03: Functions
 * @dev Introducing function visibility and state mutability.
 */
contract Functions {
    uint256 public count;

    // 'public' functions can be called by anyone
    // This is a state-changing function (it costs gas)
    function increment() public {
        count += 1;
    }

    // 'view' means it reads from state but doesn't change it
    function getCount() public view returns (uint256) {
        return count;
    }

    // 'pure' means it doesn't even read from state
    function add(uint256 a, uint256 b) public pure returns (uint256) {
        return a + b;
    }

    // 'private' functions can only be called from within this contract
    function _internalHelper() private pure returns (string memory) {
        return "Hidden logic";
    }
}
