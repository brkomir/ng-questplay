// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract WhispersV2 {
    /// @notice Converts a compressed uint256 array into standard uint256[].
    function compressedWhisper() public pure returns (uint256[] memory array) {
        assembly {
            array := mload(0x40)

            let offset := 0x20
            let count := 0

            for { let calldataoffset := 0x4 } lt(calldataoffset, calldatasize()) {} {
                let length := calldataload(calldataoffset)
                length := shr(mul(31, 8), length)

                calldataoffset := add(calldataoffset, 0x1)

                let word := calldataload(calldataoffset)

                word := shr(mul(sub(0x20, length), 8), word)

                mstore(add(offset, array), word)

                calldataoffset := add(calldataoffset, length)
                offset := add(offset, 0x20)
                count := add(count, 1)
            }

            mstore(array, count)
            mstore(0x40, add(array, offset))
        }
    }
}
