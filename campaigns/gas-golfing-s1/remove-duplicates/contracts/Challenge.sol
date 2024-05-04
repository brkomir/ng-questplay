// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Challenge {
    // NOTE: input array length is max 64 elements
    function dispelDuplicates(uint8[] calldata input) external pure returns (uint8[] memory) {
        assembly {
            // Allocate memory for the output array; assume maximum input length is 64
            let increment := 0x20

            let outputOffset := add(0xc0, 0x20) // Start after the length slot
            // Initialize a 256-bit vector to track seen uint8 values

            if eq(calldatasize(), input.offset) { return(0x0, 0x20) }

            mstore(0xa0, 0x20)

            let seen := 0

            // *** 1 *** //
            let val := calldataload(input.offset)
            let mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, 1)
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 1 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 2 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 3 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 4 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 5 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 6 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 7 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }

            // *** 8 *** //
            val := calldataload(input.offset)
            mask := shl(val, 1)
            input.offset := add(input.offset, increment)
            // Check if the element has been seen; if not, store it and update the seen vector
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, increment)
            }

            if eq(calldatasize(), input.offset) {
                // Set the length of the output array
                mstore(0xc0, div(sub(outputOffset, 0xe0), 0x20))
                return(0xa0, sub(outputOffset, 0x80))
            }
        }
    }
}
