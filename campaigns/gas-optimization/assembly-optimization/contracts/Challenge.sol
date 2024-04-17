// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.19;

abstract contract Challenge {
    /**
     * @notice Returns a copy of the given array in a gas efficient way.
     * @dev This contract will be called internally.
     * @param array The array to copy.
     * @return copy The copied array.
     */
    function copyArray(bytes memory array) internal pure returns (bytes memory copy) {
        assembly {
            let length := mload(array)
            copy := mload(0x40)
            mstore(copy, length)
            mstore(0x40, add(copy, add(length, 0x20)))
            for { let i := 0x20 } lt(i, add(length, 0x20)) { i := add(i, 0x20) } {
                mstore(add(copy, i), mload(add(array, i)))
            }
        }
    }
}
