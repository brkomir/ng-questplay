// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract SafeMath {
    /// @notice Returns lhs + rhs.
    /// @dev Reverts on overflow / underflow.
    function add(int256 lhs, int256 rhs) public pure returns (int256 result) {
        assembly {
            result := add(lhs, rhs)
            // Check if signs of lhs and rhs are the same, but different from the result
            if and(eq(sgt(lhs, 0), sgt(rhs, 0)), not(eq(sgt(result, 0), sgt(lhs, 0)))) { revert(0, 0) }
        }
    }

    // 6 - (-3) = 9
    /// @notice Returns lhs - rhs.
    /// @dev Reverts on overflow / underflow.
    function sub(int256 lhs, int256 rhs) public pure returns (int256 result) {
        assembly {
            result := sub(lhs, rhs)
            if and(eq(sgt(lhs, 0), slt(rhs, 0)), not(eq(sgt(result, 0), sgt(lhs, 0)))) { revert(0, 0) }
        }
    }

    /// @notice Returns lhs * rhs.
    /// @dev Reverts on overflow / underflow.
    function mul(int256 lhs, int256 rhs) public pure returns (int256 result) {
        // Convert this to assembly
        assembly {
            result := mul(lhs, rhs)
            if iszero(or(iszero(rhs), eq(sdiv(result, rhs), lhs))) { revert(0, 0) }
        }
    }

    /// @notice Returns lhs / rhs.
    /// @dev Reverts on overflow / underflow.
    function div(int256 lhs, int256 rhs) public pure returns (int256 result) {
        // Convert this to assembly
        assembly {
            result := sdiv(lhs, rhs)
            if iszero(or(iszero(rhs), eq(mul(result, rhs), lhs))) { revert(0, 0) }
        }
    }
}
