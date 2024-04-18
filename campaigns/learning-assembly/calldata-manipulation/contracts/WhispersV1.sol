// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract WhispersV1 {
    /// @notice Read and return the uint256 appended behind the expected calldata.
    function whisperUint256() external pure returns (uint256 value) {
        assembly {
            value := calldataload(0x4)
        }
    }

    /// @notice Read and return the string appended behind the expected calldata.
    /// @dev The string is abi-encoded.
    function whisperString() external pure returns (string memory str) {
        assembly {
            let ptr := mload(0x40)
            calldatacopy(ptr, 0x24, calldatasize())
            str := ptr

            mstore(0x40, add(ptr, sub(calldatasize(), 0x24)))
        }
    }
}
