// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Elegy2 {
    uint32[] public lines;
    uint256 public totalSum;

    constructor(uint32[] memory _lines) {
        lines = _lines;
    }

    function play(uint256 nonce) external {
        uint256 length = lines.length;
        uint256 sum;

        for (uint256 i = 0; i < length; i++) {
            sum += (i * nonce) * lines[i];
        }

        totalSum = sum;
    }
}
