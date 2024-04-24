// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Challenge {
    // NOTE: input array length is max 64 elements
    function dispelDuplicates(uint8[] calldata input) external pure returns (uint8[] memory output) {
        assembly {
            // Allocate memory for the output array; assume maximum input length is 64
            let increment := 0x20
            output := 0x60

            let outputOffset := add(output, increment) // Start after the length slot

            // Initialize a 256-bit vector to track seen uint8 values
            let seen := 0
            let len := calldatasize()
            let mask := 0
            let val := 0

            // Iterate over each element in the input data
            for {} lt(input.offset, len) { input.offset := add(input.offset, increment) } {
                val := calldataload(input.offset)
                mask := shl(val, 1)

                // Check if the element has been seen; if not, store it and update the seen vector
                if iszero(and(seen, mask)) {
                    seen := or(seen, mask)
                    mstore(outputOffset, val)
                    outputOffset := add(outputOffset, increment)
                    continue
                }

                input.length := sub(input.length, 1)
            }

            // Set the length of the output array
            mstore(output, input.length)
            // Update the free memory pointer
            mstore(0x40, outputOffset)
        }
    }
}
