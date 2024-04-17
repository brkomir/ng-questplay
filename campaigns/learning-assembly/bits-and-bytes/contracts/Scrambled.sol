// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Scrambled {
    /// @notice Recover an address that has been scrambled...
    function recoverAddress(bytes32 value) public pure returns (address rvalue) {
        assembly {
            // step 1

            let mask := shl(8, shr(sub(256, 64), not(0)))
            rvalue := and(value, mask)

            rvalue := shl(40, rvalue)

            // // step 2
            mask := shl(88, shr(sub(256, 48), not(0)))
            let part2 := and(value, mask)
            part2 := shr(88, part2)

            rvalue := or(rvalue, part2)

            // // step 3
            mask := shl(200, shr(sub(256, 48), not(0)))
            let part3 := and(value, mask)
            part3 := shr(200, part3)

            rvalue := or(shl(48, rvalue), part3)
        }
    }
}
