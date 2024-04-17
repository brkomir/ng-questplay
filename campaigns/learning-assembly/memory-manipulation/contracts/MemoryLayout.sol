// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract MemoryLayout {
    /// @notice Create an uint256 memory array.
    /// @param size The size of the array.
    /// @param value The initial value of each element of the array.
    function createUintArray(uint256 size, uint256 value) public pure returns (uint256[] memory array) {
        assembly {
            array := mload(0x40)

            mstore(array, size)

            for { let i := 1 } lt(i, add(size, 1)) { i := add(i, 1) } {
                let offset := mul(i, 0x20)
                mstore(add(array, offset), value)
            }

            mstore(0x40, add(array, mul(add(size, 1), 0x20)))
        }
    }

    /// @notice Create a bytes memory array.
    /// @param size The size of the array.
    /// @param value The initial value of each element of the array.
    function createBytesArray(uint256 size, bytes1 value) public pure returns (bytes memory array) {
        assembly {
            array := mload(0x40)

            mstore(array, size)

            let offset := 0x20

            for { let i := 1 } lt(i, add(size, 1)) { i := add(i, 1) } {
                mstore(add(array, offset), value)

                offset := add(offset, 1)
            }

            mstore(0x40, add(array, offset))
        }
    }
}
