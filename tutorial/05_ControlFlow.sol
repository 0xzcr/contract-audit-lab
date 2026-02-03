// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title Tutorial 05: Control Flow
 * @dev Introducing if/else logic and loops.
 */
contract ControlFlow {
    uint256[] public numbers;

    // A function to add a number only if it's even
    function addIfEven(uint256 _number) public {
        if (_number % 2 == 0) {
            numbers.push(_number);
        } else {
            // Do nothing or handle the odd case
        }
    }

    // A loop to sum all numbers in the array
    function sumAll() public view returns (uint256) {
        uint256 total = 0;
        for (uint256 i = 0; i < numbers.length; i++) {
            total += numbers[i];
        }
        return total;
    }
}
