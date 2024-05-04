// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Challenge {
    // NOTE: input array length is max 64 elements
    function dispelDuplicates(uint8[] calldata input) external pure returns (uint8[] memory) {
        assembly {
            // Allocate memory for the output array; assume maximum input length is 64
            let increment := 0x20

            let outputOffset := 0xe0 // Start after the length slot
            // Initialize a 256-bit vector to track seen uint8  calldataload(input.offset)ues

            if eq(calldatasize(), input.offset) { return(0x0, 0x20) }

            mstore(0xa0, 0x20)

            let seen := 0

            // *** 1 *** //
            let mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, 1)
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            // Check if the element has been seen; if not, store it and update the seen vector
            mask := shl(calldataload(input.offset), 1)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, calldataload(input.offset))
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }
            input.offset := add(input.offset, increment)
            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, shr(5, sub(outputOffset, 0xe0)))
                return(0xa0, sub(outputOffset, 0x80))
            }
        }
    }
}
