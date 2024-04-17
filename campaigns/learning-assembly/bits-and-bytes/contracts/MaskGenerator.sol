// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract MaskGenerator {
    /// @notice Generates a mask.
    /// @param nBytes Width of mask in bytes.
    /// @param at Start of bytemask (little endian index)
    /// @param reversed If true, bytemask is a mask of 0s. Otherwise, bytemask is a regular mask of 1s.
    /// @dev Should revert if (`nBytes` + `at` > 32)
    function generateMask(uint256 nBytes, uint256 at, bool reversed) public pure returns (uint256 mask) {
        assembly {
            if gt(add(nBytes, at), 32) { revert(0, 0) }

            // make all 1s mask
            mask := not(0)
            // shift left to get 1s in correct width
            mask := shr(sub(256, mul(8, nBytes)), mask)
            // shift left to get 1s in correct position
            mask := shl(mul(8, at), mask)

            if reversed { mask := not(mask) }

            // mask := not(0)
            // mask := shl(mul(8, sub(32, add(nBytes, at))), mask)
            // mask := shr(mul(8, at), mask)

            // if reversed {
            //     mask := not(mask)
            // }
        }
    }
}
