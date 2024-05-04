// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Challenge {
    /**
     * @dev Converts an integer to roman numerals
     * @param n Integer to convert to roman numerals (0 <= _n <= 3999)
     * @return  String of roman numerals
     */
    function romanify(uint256 n) public pure returns (string memory) {
        // Break down the number into thousands, hundreds, tens, and units
        // Concatenate Roman numerals from thousands to units
        return string(abi.encodePacked(_getThousands(n), _getHundreds(n), _getTens(n), _getUnits(n)));
    }

    function _getThousands(uint256 n) private pure returns (string memory) {
        unchecked {
            uint256 thousands = n / 1000;
            return thousands == 0 ? "" : thousands == 1 ? "M" : thousands == 2 ? "MM" : "MMM";
        }
    }

    function _getHundreds(uint256 n) private pure returns (string memory) {
        unchecked {
            uint256 hundreds = (n % 1000) / 100;
            return hundreds == 0
                ? ""
                : hundreds == 1
                    ? "C"
                    : hundreds == 2
                        ? "CC"
                        : hundreds == 3
                            ? "CCC"
                            : hundreds == 4
                                ? "CD"
                                : hundreds == 5 ? "D" : hundreds == 6 ? "DC" : hundreds == 7 ? "DCC" : hundreds == 8 ? "DCCC" : "CM";
        }
    }

    function _getTens(uint256 n) private pure returns (string memory) {
        unchecked {
            uint256 tens = (n % 100) / 10;
            return tens == 0
                ? ""
                : tens == 1
                    ? "X"
                    : tens == 2
                        ? "XX"
                        : tens == 3
                            ? "XXX"
                            : tens == 4 ? "XL" : tens == 5 ? "L" : tens == 6 ? "LX" : tens == 7 ? "LXX" : tens == 8 ? "LXXX" : "XC";
        }
    }

    function _getUnits(uint256 n) private pure returns (string memory) {
        unchecked {
            uint256 units = n % 10;
            return units == 0
                ? ""
                : units == 1
                    ? "I"
                    : units == 2
                        ? "II"
                        : units == 3
                            ? "III"
                            : units == 4 ? "IV" : units == 5 ? "V" : units == 6 ? "VI" : units == 7 ? "VII" : units == 8 ? "VIII" : "IX";
        }
    }
}
