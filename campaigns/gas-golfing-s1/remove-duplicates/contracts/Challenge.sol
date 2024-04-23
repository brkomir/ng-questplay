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

            // always copy the first element if present
            if lt(inputOffset, calldatasize()) {
                let value := calldataload(inputOffset)
                seen := or(seen, shl(value, 0x1))
                mstore(outputOffset, value)
                outputOffset := 0xc0 // 0xa0 + 0x20
                inputOffset := 0x64 // 0x44 + 0x20
            }

            let start := inputOffset
            // copy the rest of the elements if they are not duplicates
            for {} lt(inputOffset, calldatasize()) {} {
                let mask := shl(calldataload(inputOffset), 0x1)
                if iszero(and(seen, mask)) {
                    seen := or(seen, mask)
                    // mstore(outputOffset, calldataload(inputOffset))
                    // outputOffset := add(outputOffset, 0x20)
                    inputOffset := add(inputOffset, 0x20)
                    if eq(inputOffset, calldatasize()) {
                        calldatacopy(outputOffset, start, sub(inputOffset, start))
                        outputOffset := add(outputOffset, sub(inputOffset, start))
                    }
                    continue
                }

                // copy the next x elements from the start value
                calldatacopy(outputOffset, start, sub(inputOffset, start))
                outputOffset := add(outputOffset, sub(inputOffset, start))
                inputOffset := add(inputOffset, 0x20)
                start := inputOffset
            }

            // set the length of the output
            mstore(0x80, shr(5, sub(outputOffset, 0xa0)))
            // set the free memory pointer
            mstore(0x40, outputOffset)
        }
    }
}
