// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Challenge {
    function dispelDuplicates(uint8[] calldata) external pure returns (uint8[] memory output) {
        assembly {
            // set to the free memory pointer
            output := 0x80
            // bitfield to keep track of seen elements
            let seen := 0
            // output offset to write the next element
            let outputOffset := 0xa0 // 0x80 + 0x20
            // calldata offset of the next element to read
            let inputOffset := 0x44 // 0x4 (selector) + 0x20 (calldata location) + 0x20 (length)

            if iszero(calldataload(0x24)) {
                // set the length of the output
                mstore(0x80, 0)
                // set the free memory pointer
                mstore(0x40, 0xa0)
                return(0x80, 0x20)
            }

            // always copy the first element if present
            if lt(inputOffset, calldatasize()) {
                let value := calldataload(inputOffset)
                seen := or(seen, shl(value, 0x1))
                mstore(outputOffset, value)
                outputOffset := 0xc0 // 0xa0 + 0x20
                inputOffset := 0x64 // 0x44 + 0x20
            }

            // copy the rest of the elements if they are not duplicates
            for {} lt(inputOffset, calldatasize()) {} {
                let mask := shl(calldataload(inputOffset), 0x1)
                if iszero(and(seen, mask)) {
                    seen := or(seen, mask)
                    mstore(outputOffset, calldataload(inputOffset))
                    outputOffset := add(outputOffset, 0x20)
                    inputOffset := add(inputOffset, 0x20)
                    continue
                }

                inputOffset := add(inputOffset, 0x20)
            }

            // set the length of the output
            mstore(0x80, shr(5, sub(outputOffset, 0xa0)))
            // set the free memory pointer
            mstore(0x40, outputOffset)
        }
    }
}
