// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract DynamicArray {
    /// @notice Copies `array` into a new memory array
    /// and pushes `value` into the new array.
    /// @return array_ The new array to return.
    function push(uint256[] memory array, uint256 value) public pure returns (uint256[] memory array_) {
        assembly {
            let size := mload(array)
            array_ := mload(0x40)

            mstore(array_, add(size, 1))

            let offset := 0x20

            for { let i := 0 } lt(i, size) { i := add(i, 1) } {
                let val := mload(add(array, offset))
                mstore(add(array_, offset), val)
                offset := add(offset, 0x20)
            }

            mstore(add(array_, offset), value)

            offset := add(offset, 0x20)

            mstore(0x40, add(array_, offset))
        }
    }

    /// @notice Pops the last element from a memory array.
    /// @dev Reverts if array is empty.
    function pop(uint256[] memory array) public pure returns (uint256[] memory array_) {
        // console2.log("l1", array.length);
        // console2.log(array[0]);
        // console2.log(array[1]);
        // console2.log(array[2]);

        // bytes32 lastIndex;
        // bytes32 freeMemPtr;

        assembly {
            let size := mload(array)
            if eq(size, 0) { revert(0, 0) }

            let lastIndex := add(array, mul(size, 0x20))
            let freeMemPtr := mload(0x40)

            if eq(freeMemPtr, add(lastIndex, 0x20)) { mstore(freeMemPtr, lastIndex) }

            mstore(array, sub(size, 1))

            array_ := array
        }

        // console2.log("l2", array.length);
        // console2.log(array_[0]);
        // console2.log(array_[1]);

        // console2.logBytes32(lastIndex);
        // console2.logBytes32(freeMemPtr);
    }

    /// @notice Pops the `index`th element from a memory array.
    /// @dev Reverts if index is out of bounds.
    function popAt(uint256[] memory array, uint256 index) public pure returns (uint256[] memory array_) {
        assembly {
            // [1, 2, 3]
            // index = 1
            // size = 3
            //
            let size := mload(array)
            if gt(index, sub(size, 1)) { revert(0, 0) }

            let lastIndex := add(array, mul(size, 0x20))
            let freeMemPtr := mload(0x40)

            for { let i := add(index, 1) } lt(i, size) { i := add(i, 1) } {
                let dst := add(array, mul(i, 0x20))
                let src := add(dst, 0x20)
                mstore(dst, mload(src))
            }

            mstore(array, sub(size, 1))

            if eq(freeMemPtr, add(lastIndex, 0x20)) { mstore(freeMemPtr, lastIndex) }
        }
    }
}
