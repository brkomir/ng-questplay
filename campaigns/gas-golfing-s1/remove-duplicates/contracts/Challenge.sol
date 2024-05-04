// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Challenge {
    // NOTE: input array length is max 64 elements
    function dispelDuplicates(uint8[] calldata input) external pure returns (uint8[] memory output) {
        assembly {
            // Allocate memory for the output array; assume maximum input length is 64
            let increment := 0x20
            output := 0xa0

            let outputOffset := add(output, 0x20) // Start after the length slot
            // Initialize a 256-bit vector to track seen uint8 values
            let seen := 0

            // Iterate over each element in the input data
            for {} 1 {} {
                if eq(calldatasize(), input.offset) { break }
                let val := calldataload(input.offset)
                let mask := shl(val, 1)
                input.offset := add(input.offset, increment)
                // Check if the element has been seen; if not, store it and update the seen vector
                if iszero(and(seen, mask)) {
                    mstore(outputOffset, val)
                    seen := or(seen, mask)
                    outputOffset := add(outputOffset, increment)
                    continue
                }
            }

            // Set the length of the output array
            mstore(output, div(sub(outputOffset, 0xc0), 0x20))
        }
    }
}
