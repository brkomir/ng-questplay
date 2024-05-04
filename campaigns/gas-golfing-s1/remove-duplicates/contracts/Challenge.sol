// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Challenge {
    // NOTE: input array length is max 64 elements
    function dispelDuplicates(uint8[] calldata) external pure returns (uint8[] memory) {
        assembly {
            let size := calldatasize()
            if eq(size, 0x44) { return(0x00, 0x20) }

            mstore(0x00, 0x20)

            // *** 1 *** //
            mstore(0x40, calldataload(0x44))

            if eq(size, 0x64) {
                mstore(0x20, 0x01)
                return(0x00, 0x20)
            }

            let outputOffset := 0x60

            let seen := shl(calldataload(0x44), 1)
            // *** 2 *** //
            let val := calldataload(0x64)
            let mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x84) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 3 *** //
            val := calldataload(0x84)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0xa4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 4 *** //
            val := calldataload(0xa4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0xc4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 5 *** //
            val := calldataload(0xc4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0xe4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 6 *** //
            val := calldataload(0xe4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x104) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 7 *** //
            val := calldataload(0x104)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x124) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 8 *** //
            val := calldataload(0x124)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x144) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 9 *** //
            val := calldataload(0x144)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x164) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 10 *** //
            val := calldataload(0x164)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x184) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 11 *** //
            val := calldataload(0x184)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x1a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 12 *** //
            val := calldataload(0x1a4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x1c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 13 *** //
            val := calldataload(0x1c4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x1e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 14 *** //
            val := calldataload(0x1e4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x204) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 15 *** //
            val := calldataload(0x204)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x224) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 16 *** //
            val := calldataload(0x224)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x244) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 17 *** //
            val := calldataload(0x244)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x264) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 18 *** //
            val := calldataload(0x264)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x284) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 19 *** //
            val := calldataload(0x284)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x2a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 20 *** //
            val := calldataload(0x2a4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x2c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 21 *** //
            val := calldataload(0x2c4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x2e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 22 *** //
            val := calldataload(0x2e4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x304) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 23 *** //
            val := calldataload(0x304)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x324) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 24 *** //
            val := calldataload(0x324)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x344) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 25 *** //
            val := calldataload(0x344)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x364) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 26 *** //
            val := calldataload(0x364)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x384) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 27 *** //
            val := calldataload(0x384)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x3a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 28 *** //
            val := calldataload(0x3a4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x3c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 29 *** //
            val := calldataload(0x3c4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x3e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 30 *** //
            val := calldataload(0x3e4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x404) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 31 *** //
            val := calldataload(0x404)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x424) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 32 *** //
            val := calldataload(0x424)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x444) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 33 *** //
            val := calldataload(0x444)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x464) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 34 *** //
            val := calldataload(0x464)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x484) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 35 *** //
            val := calldataload(0x484)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x4a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 36 *** //
            val := calldataload(0x4a4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x4c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 37 *** //
            val := calldataload(0x4c4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x4e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 38 *** //
            val := calldataload(0x4e4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x504) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 39 *** //
            val := calldataload(0x504)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x524) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 40 *** //
            val := calldataload(0x524)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x544) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 41 *** //
            val := calldataload(0x544)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x564) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 42 *** //
            val := calldataload(0x564)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x584) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 43 *** //
            val := calldataload(0x584)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x5a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 44 *** //
            val := calldataload(0x5a4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x5c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 45 *** //
            val := calldataload(0x5c4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x5e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 46 *** //
            val := calldataload(0x5e4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x604) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 47 *** //
            val := calldataload(0x604)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x624) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 48 *** //
            val := calldataload(0x624)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x644) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 49 *** //
            val := calldataload(0x644)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x664) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 50 *** //
            val := calldataload(0x664)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x684) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 51 *** //
            val := calldataload(0x684)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x6a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 52 *** //
            val := calldataload(0x6a4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x6c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 53 *** //
            val := calldataload(0x6c4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x6e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 54 *** //
            val := calldataload(0x6e4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x704) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 55 *** //
            val := calldataload(0x704)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x724) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 56 *** //
            val := calldataload(0x724)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x744) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 57 *** //
            val := calldataload(0x744)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x764) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 58 *** //
            val := calldataload(0x764)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x784) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 59 *** //
            val := calldataload(0x784)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x7a4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 60 *** //
            val := calldataload(0x7a4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x7c4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 61 *** //
            val := calldataload(0x7c4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x7e4) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 62 *** //
            val := calldataload(0x7e4)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x804) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 63 *** //
            val := calldataload(0x804)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }
            if eq(size, 0x824) {
                mstore(0x20, shr(5, sub(outputOffset, 0x40)))
                return(0x00, outputOffset)
            }

            // *** 64 *** //
            val := calldataload(0x824)
            mask := shl(val, 0x01)
            if iszero(and(seen, mask)) {
                mstore(outputOffset, val)
                seen := or(seen, mask)
                outputOffset := add(outputOffset, 0x20)
            }

            mstore(0x20, shr(5, sub(outputOffset, 0x40)))
            return(0x00, outputOffset)
        }
    }
}
