// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Challenge {
    // NOTE: input array length is max 64 elements
    function dispelDuplicates(uint8[] calldata input) external pure returns (uint8[] memory) {
        assembly {
            // Allocate memory for the output array; assume maximum input length is 64
            let increment := 0x20

            let outputOffset := 0x40 // Start after the length slot
            // Initialize a 256-bit vector to track seen uint8  calldataload(input.offset)ues

            if eq(calldatasize(), 0x44) { return(0x0, 0x20) }

            mstore(0x00, 0x20)

            let seen := 0

            // *** 1 *** //
            if iszero(and(seen, shl(calldataload(0x44), 1))) {
                mstore(outputOffset, calldataload(0x44))
                seen := or(seen, shl(calldataload(0x44), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x64) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 2 *** //
            if iszero(and(seen, shl(calldataload(0x64), 1))) {
                mstore(outputOffset, calldataload(0x64))
                seen := or(seen, shl(calldataload(0x64), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x84) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 3 *** //
            if iszero(and(seen, shl(calldataload(0x84), 1))) {
                mstore(outputOffset, calldataload(0x84))
                seen := or(seen, shl(calldataload(0x84), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0xa4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 4 *** //
            if iszero(and(seen, shl(calldataload(0xa4), 1))) {
                mstore(outputOffset, calldataload(0xa4))
                seen := or(seen, shl(calldataload(0xa4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0xc4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 5 *** //
            if iszero(and(seen, shl(calldataload(0xc4), 1))) {
                mstore(outputOffset, calldataload(0xc4))
                seen := or(seen, shl(calldataload(0xc4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0xe4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 6 *** //
            if iszero(and(seen, shl(calldataload(0xe4), 1))) {
                mstore(outputOffset, calldataload(0xe4))
                seen := or(seen, shl(calldataload(0xe4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x104) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 7 *** //
            if iszero(and(seen, shl(calldataload(0x104), 1))) {
                mstore(outputOffset, calldataload(0x104))
                seen := or(seen, shl(calldataload(0x104), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x124) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 8 *** //
            if iszero(and(seen, shl(calldataload(0x124), 1))) {
                mstore(outputOffset, calldataload(0x124))
                seen := or(seen, shl(calldataload(0x124), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x144) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 9 *** //
            if iszero(and(seen, shl(calldataload(0x144), 1))) {
                mstore(outputOffset, calldataload(0x144))
                seen := or(seen, shl(calldataload(0x144), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x164) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 10 *** //
            if iszero(and(seen, shl(calldataload(0x164), 1))) {
                mstore(outputOffset, calldataload(0x164))
                seen := or(seen, shl(calldataload(0x164), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x184) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 11 *** //
            if iszero(and(seen, shl(calldataload(0x184), 1))) {
                mstore(outputOffset, calldataload(0x184))
                seen := or(seen, shl(calldataload(0x184), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x1a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 12 *** //
            if iszero(and(seen, shl(calldataload(0x1a4), 1))) {
                mstore(outputOffset, calldataload(0x1a4))
                seen := or(seen, shl(calldataload(0x1a4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x1c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 13 *** //
            if iszero(and(seen, shl(calldataload(0x1c4), 1))) {
                mstore(outputOffset, calldataload(0x1c4))
                seen := or(seen, shl(calldataload(0x1c4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x1e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 14 *** //
            if iszero(and(seen, shl(calldataload(0x1e4), 1))) {
                mstore(outputOffset, calldataload(0x1e4))
                seen := or(seen, shl(calldataload(0x1e4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x204) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 15 *** //
            if iszero(and(seen, shl(calldataload(0x204), 1))) {
                mstore(outputOffset, calldataload(0x204))
                seen := or(seen, shl(calldataload(0x204), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x224) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 16 *** //
            if iszero(and(seen, shl(calldataload(0x224), 1))) {
                mstore(outputOffset, calldataload(0x224))
                seen := or(seen, shl(calldataload(0x224), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x244) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 17 *** //
            if iszero(and(seen, shl(calldataload(0x244), 1))) {
                mstore(outputOffset, calldataload(0x244))
                seen := or(seen, shl(calldataload(0x244), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x264) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 18 *** //
            if iszero(and(seen, shl(calldataload(0x264), 1))) {
                mstore(outputOffset, calldataload(0x264))
                seen := or(seen, shl(calldataload(0x264), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x284) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 19 *** //
            if iszero(and(seen, shl(calldataload(0x284), 1))) {
                mstore(outputOffset, calldataload(0x284))
                seen := or(seen, shl(calldataload(0x284), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x2a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 20 *** //
            if iszero(and(seen, shl(calldataload(0x2a4), 1))) {
                mstore(outputOffset, calldataload(0x2a4))
                seen := or(seen, shl(calldataload(0x2a4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x2c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 21 *** //
            if iszero(and(seen, shl(calldataload(0x2c4), 1))) {
                mstore(outputOffset, calldataload(0x2c4))
                seen := or(seen, shl(calldataload(0x2c4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x2e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 22 *** //
            if iszero(and(seen, shl(calldataload(0x2e4), 1))) {
                mstore(outputOffset, calldataload(0x2e4))
                seen := or(seen, shl(calldataload(0x2e4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x304) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 23 *** //
            if iszero(and(seen, shl(calldataload(0x304), 1))) {
                mstore(outputOffset, calldataload(0x304))
                seen := or(seen, shl(calldataload(0x304), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x324) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 24 *** //
            if iszero(and(seen, shl(calldataload(0x324), 1))) {
                mstore(outputOffset, calldataload(0x324))
                seen := or(seen, shl(calldataload(0x324), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x344) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 25 *** //
            if iszero(and(seen, shl(calldataload(0x344), 1))) {
                mstore(outputOffset, calldataload(0x344))
                seen := or(seen, shl(calldataload(0x344), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x364) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 26 *** //
            if iszero(and(seen, shl(calldataload(0x364), 1))) {
                mstore(outputOffset, calldataload(0x364))
                seen := or(seen, shl(calldataload(0x364), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x384) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 27 *** //
            if iszero(and(seen, shl(calldataload(0x384), 1))) {
                mstore(outputOffset, calldataload(0x384))
                seen := or(seen, shl(calldataload(0x384), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x3a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 28 *** //
            if iszero(and(seen, shl(calldataload(0x3a4), 1))) {
                mstore(outputOffset, calldataload(0x3a4))
                seen := or(seen, shl(calldataload(0x3a4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x3c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 29 *** //
            if iszero(and(seen, shl(calldataload(0x3c4), 1))) {
                mstore(outputOffset, calldataload(0x3c4))
                seen := or(seen, shl(calldataload(0x3c4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x3e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 30 *** //
            if iszero(and(seen, shl(calldataload(0x3e4), 1))) {
                mstore(outputOffset, calldataload(0x3e4))
                seen := or(seen, shl(calldataload(0x3e4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x404) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 31 *** //
            if iszero(and(seen, shl(calldataload(0x404), 1))) {
                mstore(outputOffset, calldataload(0x404))
                seen := or(seen, shl(calldataload(0x404), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x424) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 32 *** //
            if iszero(and(seen, shl(calldataload(0x424), 1))) {
                mstore(outputOffset, calldataload(0x424))
                seen := or(seen, shl(calldataload(0x424), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x444) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 33 *** //
            if iszero(and(seen, shl(calldataload(0x444), 1))) {
                mstore(outputOffset, calldataload(0x444))
                seen := or(seen, shl(calldataload(0x444), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x464) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 34 *** //
            if iszero(and(seen, shl(calldataload(0x464), 1))) {
                mstore(outputOffset, calldataload(0x464))
                seen := or(seen, shl(calldataload(0x464), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x484) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 35 *** //
            if iszero(and(seen, shl(calldataload(0x484), 1))) {
                mstore(outputOffset, calldataload(0x484))
                seen := or(seen, shl(calldataload(0x484), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x4a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 36 *** //
            if iszero(and(seen, shl(calldataload(0x4a4), 1))) {
                mstore(outputOffset, calldataload(0x4a4))
                seen := or(seen, shl(calldataload(0x4a4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x4c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 37 *** //
            if iszero(and(seen, shl(calldataload(0x4c4), 1))) {
                mstore(outputOffset, calldataload(0x4c4))
                seen := or(seen, shl(calldataload(0x4c4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x4e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 38 *** //
            if iszero(and(seen, shl(calldataload(0x4e4), 1))) {
                mstore(outputOffset, calldataload(0x4e4))
                seen := or(seen, shl(calldataload(0x4e4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x504) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 39 *** //
            if iszero(and(seen, shl(calldataload(0x504), 1))) {
                mstore(outputOffset, calldataload(0x504))
                seen := or(seen, shl(calldataload(0x504), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x524) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 40 *** //
            if iszero(and(seen, shl(calldataload(0x524), 1))) {
                mstore(outputOffset, calldataload(0x524))
                seen := or(seen, shl(calldataload(0x524), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x544) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 41 *** //
            if iszero(and(seen, shl(calldataload(0x544), 1))) {
                mstore(outputOffset, calldataload(0x544))
                seen := or(seen, shl(calldataload(0x544), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x564) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 42 *** //
            if iszero(and(seen, shl(calldataload(0x564), 1))) {
                mstore(outputOffset, calldataload(0x564))
                seen := or(seen, shl(calldataload(0x564), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x584) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 43 *** //
            if iszero(and(seen, shl(calldataload(0x584), 1))) {
                mstore(outputOffset, calldataload(0x584))
                seen := or(seen, shl(calldataload(0x584), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x5a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 44 *** //
            if iszero(and(seen, shl(calldataload(0x5a4), 1))) {
                mstore(outputOffset, calldataload(0x5a4))
                seen := or(seen, shl(calldataload(0x5a4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x5c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 45 *** //
            if iszero(and(seen, shl(calldataload(0x5c4), 1))) {
                mstore(outputOffset, calldataload(0x5c4))
                seen := or(seen, shl(calldataload(0x5c4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x5e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 46 *** //
            if iszero(and(seen, shl(calldataload(0x5e4), 1))) {
                mstore(outputOffset, calldataload(0x5e4))
                seen := or(seen, shl(calldataload(0x5e4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x604) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 47 *** //
            if iszero(and(seen, shl(calldataload(0x604), 1))) {
                mstore(outputOffset, calldataload(0x604))
                seen := or(seen, shl(calldataload(0x604), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x624) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 48 *** //
            if iszero(and(seen, shl(calldataload(0x624), 1))) {
                mstore(outputOffset, calldataload(0x624))
                seen := or(seen, shl(calldataload(0x624), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x644) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 49 *** //
            if iszero(and(seen, shl(calldataload(0x644), 1))) {
                mstore(outputOffset, calldataload(0x644))
                seen := or(seen, shl(calldataload(0x644), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x664) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 50 *** //
            if iszero(and(seen, shl(calldataload(0x664), 1))) {
                mstore(outputOffset, calldataload(0x664))
                seen := or(seen, shl(calldataload(0x664), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x684) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 51 *** //
            if iszero(and(seen, shl(calldataload(0x684), 1))) {
                mstore(outputOffset, calldataload(0x684))
                seen := or(seen, shl(calldataload(0x684), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x6a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 52 *** //
            if iszero(and(seen, shl(calldataload(0x6a4), 1))) {
                mstore(outputOffset, calldataload(0x6a4))
                seen := or(seen, shl(calldataload(0x6a4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x6c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 53 *** //
            if iszero(and(seen, shl(calldataload(0x6c4), 1))) {
                mstore(outputOffset, calldataload(0x6c4))
                seen := or(seen, shl(calldataload(0x6c4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x6e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 54 *** //
            if iszero(and(seen, shl(calldataload(0x6e4), 1))) {
                mstore(outputOffset, calldataload(0x6e4))
                seen := or(seen, shl(calldataload(0x6e4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x704) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 55 *** //
            if iszero(and(seen, shl(calldataload(0x704), 1))) {
                mstore(outputOffset, calldataload(0x704))
                seen := or(seen, shl(calldataload(0x704), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x724) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 56 *** //
            if iszero(and(seen, shl(calldataload(0x724), 1))) {
                mstore(outputOffset, calldataload(0x724))
                seen := or(seen, shl(calldataload(0x724), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x744) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 57 *** //
            if iszero(and(seen, shl(calldataload(0x744), 1))) {
                mstore(outputOffset, calldataload(0x744))
                seen := or(seen, shl(calldataload(0x744), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x764) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 58 *** //
            if iszero(and(seen, shl(calldataload(0x764), 1))) {
                mstore(outputOffset, calldataload(0x764))
                seen := or(seen, shl(calldataload(0x764), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x784) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 59 *** //
            if iszero(and(seen, shl(calldataload(0x784), 1))) {
                mstore(outputOffset, calldataload(0x784))
                seen := or(seen, shl(calldataload(0x784), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x7a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 60 *** //
            if iszero(and(seen, shl(calldataload(0x7a4), 1))) {
                mstore(outputOffset, calldataload(0x7a4))
                seen := or(seen, shl(calldataload(0x7a4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x7c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 61 *** //
            if iszero(and(seen, shl(calldataload(0x7c4), 1))) {
                mstore(outputOffset, calldataload(0x7c4))
                seen := or(seen, shl(calldataload(0x7c4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x7e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 62 *** //
            if iszero(and(seen, shl(calldataload(0x7e4), 1))) {
                mstore(outputOffset, calldataload(0x7e4))
                seen := or(seen, shl(calldataload(0x7e4), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x804) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 63 *** //
            if iszero(and(seen, shl(calldataload(0x804), 1))) {
                mstore(outputOffset, calldataload(0x804))
                seen := or(seen, shl(calldataload(0x804), 1))
                outputOffset := add(outputOffset, increment)
            }
            if eq(calldatasize(), 0x824) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 64 *** //
            if iszero(and(seen, shl(calldataload(0x824), 1))) {
                mstore(outputOffset, calldataload(0x824))
                seen := or(seen, shl(calldataload(0x824), 1))
                outputOffset := add(outputOffset, increment)
            }
            input.offset := 0x844
            if eq(calldatasize(), 0x844) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }
        }
    }
}
