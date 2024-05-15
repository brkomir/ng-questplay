// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Challenge {
    // calldata for input = "11", inputBase = "0123456789", outputBase = "01"
    // 0x4fb2f8f0                                                       // function selector
    // 0000000000000000000000000000000000000000000000000000000000000060 // 0x04
    // 00000000000000000000000000000000000000000000000000000000000000a0 // 0x24
    // 00000000000000000000000000000000000000000000000000000000000000e0 // 0x44
    // 0000000000000000000000000000000000000000000000000000000000000002 // 0x64
    // 3131000000000000000000000000000000000000000000000000000000000000 // 0x84
    // 000000000000000000000000000000000000000000000000000000000000000a // 0xa4
    // 3031323334353637383900000000000000000000000000000000000000000000 // 0xc4
    // 0000000000000000000000000000000000000000000000000000000000000002 // 0xe4
    // 3031000000000000000000000000000000000000000000000000000000000000 // 0x104
    function transmuteBase(string calldata input, string calldata inputBase, string calldata outputBase)
        public
        pure
        returns (string memory output)
    {
        unchecked {
            assembly {
                let x04 := calldataload(0x04)
                let outputBaseBytes := calldataload(outputBase.offset)
                let inputBaseCallData := calldataload(inputBase.offset)

                let inputCallData := calldataload(add(0x24, x04))

                let decimal := 0
                let power := exp(inputBase.length, sub(input.length, 1))
                let inputSize := 32

                for { let i := 0 } lt(i, input.length) { i := add(i, 1) } {
                    if eq(i, inputSize) {
                        inputCallData := calldataload(add(add(0x24, mul(div(i, 32), 0x20)), x04))
                        inputSize := add(inputSize, 32)
                    }

                    let inputByte := byte(mod(i, 32), inputCallData)
                    let value := 0
                    let baseSize := 32

                    for { let j := 0 } lt(j, inputBase.length) { j := add(j, 1) } {
                        let inputBaseByte := byte(j, inputBaseCallData)

                        if eq(inputBaseByte, inputByte) {
                            value := j
                            break
                        }
                    }

                    decimal := add(decimal, mul(value, power))
                    power := div(power, inputBase.length)
                }

                let length
                let temp := decimal
                for {} gt(temp, 0) {} {
                    temp := div(temp, outputBase.length)
                    length := add(length, 1)
                }

                let ptr := mload(0x40)
                mstore(ptr, length)

                let end := add(ptr, add(0x20, length))

                for {} gt(decimal, 0) {} {
                    let remainder := mod(decimal, outputBase.length)
                    let valByte := byte(0, shl(mul(remainder, 8), outputBaseBytes))
                    end := sub(end, 1)
                    mstore8(end, valByte)
                    decimal := div(decimal, outputBase.length)
                }

                mstore(0x40, add(ptr, 0x80))

                output := ptr
            }
        }
    }
}

/*

// let inputCalldata :=
                    //     shl(mul(mod(i, 32), 8), calldataload(add(add(0x24, mul(div(i, 32), 0x20)), calldataload(0x04))))
                    // let mask := 0xff00000000000000000000000000000000000000000000000000000000000000
                    // let byte1 := shr(mul(31, 8), and(inputCalldata, mask))
                    // let value

                    // for { let j := 0 } lt(j, inputBaseLength) { j := add(j, 1) } {
                    //     let inputBaseCalldata := calldataload(add(add(0x24, mul(div(j, 32), 0x20)), calldataload(0x24)))
                    //     let byte2 := shr(mul(31, 8), and(inputBaseCalldata, mask))

                    //     if eq(byte1, byte2) {
                    //         value := j
                    //         break
                    //     }
                    // }

  unchecked {
        bytes memory inputBytes = bytes(input);
        bytes memory baseBytes = bytes(inputBase);
        bytes memory outputBaseBytes = bytes(outputBase);
        
        uint256 inputLength = inputBytes.length;
        uint256 inputBaseLength = baseBytes.length;
        uint256 outputBaseLength = outputBaseBytes.length;
        
        uint256 decimal = 0;
        uint256 power = 1;

        // Calculate decimal value from input
        for (uint256 i = inputLength; i > 0; i--) {
            uint256 value = 0;
            uint256 inputByte = uint8(inputBytes[i - 1]);

            // Find the value of the input byte in the base
            for (uint256 j = 0; j < inputBaseLength; j++) {
                if (uint8(baseBytes[j]) == inputByte) {
                    value = j;
                    break;
                }
            }

            decimal += value * power;
            power *= inputBaseLength;
        }

        // Calculate length of the output to allocate memory once
        uint256 tempDecimal = decimal;
        uint256 outputLength = 0;
        while (tempDecimal > 0) {
            outputLength++;
            tempDecimal /= outputBaseLength;
        }

        // Allocate memory for output
        bytes memory outputBytes = new bytes(outputLength);

        // Convert decimal to output base
        while (decimal > 0) {
            uint256 remainder = decimal % outputBaseLength;
            decimal /= outputBaseLength;
            outputBytes[--outputLength] = outputBaseBytes[remainder];
        }

        return string(outputBytes);
    }

 */
