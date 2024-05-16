// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

// Chess pieces:
// ♔, ♕, ♖, ♗, ♘, ♙, ♚, ♛, ♜, ♝, ♞, ♟
// Board characters:
// |, ■, □, \n

// 0x0000000000000000000000000000000000000000000000000000000000000001
// 0x7ce296a07ce296a17ce296a07ce299997ce2999d7ce2999c7ce296a07ce2999a

// input example:
// |♜|♞|♝|♛|♚|♝|♞|♜|\n|♟|♟|♟|♟|♟|♟|♟|♟|\n|■|□|■|□|■|□|■|□|\n|□|■|□|■|□|■|□|■|\n|■|□|■|□|■|□|■|□|\n|□|■|□|■|□|■|□|■|\n|♙|♙|♙|♙|♙|♙|♙|♙|\n|♖|♘|♗|♕|♔|♗|♘|♖|

// 7ce2999c7ce2999e7ce2999d7ce2999b7ce2999a7ce2999d7ce2999e7ce2999c7c5c6e
// 9f7ce2999f7ce2999f7ce2999f7ce2999f7ce2999f7ce2999f7ce2999f7c5c6ea00000

// 7ce2999c7ce2999e7ce2999d7ce2999b7ce2999a7ce2999d7ce2999e7ce2999c7c5c6e
// 7ce2999f7ce2999f7ce2999f7ce2999f7ce2999f7ce2999f7ce2999f7ce25c6e7c0000

// input disect:
// |♜|♞|♝|♛|♚|♝|♞|♜|\n   \x7c \xe2\x99\x9c \x7c \xe2\x99\x9e \x7c \xe2\x99\x9d \x7c \xe2\x99\x9b \x7c \xe2\x99\x9a \x7c \xe2\x99\x9d \x7c \xe2\x99\x9e \x7c \xe2\x99\x9c \x7c \x0a
//                        0    1   2   3    4    5   6   7    8    9   10  11   12   13  14  15   16   17  18  19   20   21  22  23   24   25  26  27   28   29 30  31   32    33
//                       w: mod 3
//                       r: mod 0
// |♟|♟|♟|♟|♟|♟|♟|♟|\n   \x7c \xe2\x99\x9f \x7c \xe2\x99\x9f \x7c \xe2\x99\x9f \x7c \xe2\x99\x9f \x7c \xe2\x99\x9f \x7c \xe2\x99\x9f \x7c \xe2\x99\x9f \x7c \xe2\x99\x9f \x7c \x0a
//                        34   35  36  37   38   39  40  41   42   43  44  45   46   47  48  49   50   51  52  53   54   55  56  57   58   59  60  61   62   63  64  65   66   67
//                       w: mod 1
//                       r: mod 2
// |□|■|□|■|□|■|□|■|\n   \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \x0a
//                        68   69  70  71   72   73  74  75   76   77  78  79   80   81  82  83   84   85  86  87   88   89  90  91   92   93  94  95   96   97  98  99  100  101
//                        mod 0
// |■|□|■|□|■|□|■|□|\n   \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \x0a
//                        102  103 104 105  106 107 108 109  110  111 112 113  114  115 116 117  118  119 120 121  122  123 124 125  126  127 128 129  130  131 132 133  134  135
//                        mod 2
// |□|■|□|■|□|■|□|■|\n   \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \x0a
//                        136  137 138 139  140 141 142 143  144  145 146 147  148  149 150 151  152  153 154 155  156  157 158 159  160  161 162 163  164  165 166 167  168  169
//                        mod 0
// |■|□|■|□|■|□|■|□|\n   \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \xe2\x96\xa0 \x7c \xe2\x96\xa1 \x7c \x0a
//                        170  171 172 173  174 175 176 177  178  179 180 181  182  183 184 185  186  187 188 189  190  191 192 193  194  195 196 197  198  199 200 201  202  203
//                        mod 2
// |♙|♙|♙|♙|♙|♙|♙|♙|\n   \x7c \xe2\x99\x99 \x7c \xe2\x99\x99 \x7c \xe2\x99\x99 \x7c \xe2\x99\x99 \x7c \xe2\x99\x99 \x7c \xe2\x99\x99 \x7c \xe2\x99\x99 \x7c \xe2\x99\x99 \x7c \x0a
//                        204  205 206 207  208 209 210 211  212  213 214 215  216  217 218 219  220  221 222 223  224  225 226 227  228  229 230 231  232  233 234 235  236  237
//                        mod 0
// |♖|♘|♗|♕|♔|♗|♘|♖|     \x7c \xe2\x99\x96 \x7c \xe2\x99\x98 \x7c \xe2\x99\x97 \x7c \xe2\x99\x95 \x7c \xe2\x99\x94 \x7c \xe2\x99\x97 \x7c \xe2\x99\x98 \x7c \xe2\x99\x96 \x7c
//                        238  239 240 241  242 243 244 245  246  247 248 249  250  251 252 253  254  255 256 257  258  259 260 261  262  263 264 265  266  267 268 269  270
//                        mod 2

// stored bytes:
// 0x9c9e9d9b9a9d9e9c9f9f9f9f9f9f9f9fa0a1a0a1a0a1a0a1a1a0a1a0a1a0a1a0a0a1a0a1a0a1a0a1a1a0a1a0a1a0a1a099999999999999999698979594979896

contract Challenge {
    // Mapping from board ID to board string
    mapping(bytes32 => bytes) private boards;

    /**
     * @dev Record a board with a given id.
     * @param id  The id of the board.
     * @param board  The board to record as a string containing UTF-8 characters.
     */
    function recordBoard(bytes32 id, string calldata board) external {
        bytes memory stored = new bytes(64);
        assembly {
            let index
            let halfBoard

            let word := calldataload(board.offset)

            for { let i := 3 } lt(i, 33) { i := add(i, 4) } {
                halfBoard := or(shl(8, halfBoard), byte(i, word))
                index := add(index, 1)
            }

            word := calldataload(add(board.offset, 34))

            for { let i := 37 } lt(i, 67) { i := add(i, 4) } {
                halfBoard := or(shl(8, halfBoard), byte(sub(i, 34), word))
                index := add(index, 1)
            }

            word := calldataload(add(board.offset, 68))

            for { let i := 71 } lt(i, 101) { i := add(i, 4) } {
                halfBoard := or(shl(8, halfBoard), byte(sub(i, 68), word))
                index := add(index, 1)
            }

            word := calldataload(add(board.offset, 102))

            for { let i := 105 } lt(i, 135) { i := add(i, 4) } {
                halfBoard := or(shl(8, halfBoard), byte(sub(i, 102), word))
                index := add(index, 1)
            }

            mstore(add(stored, 0x20), halfBoard)
            halfBoard := 0

            word := calldataload(add(board.offset, 136))

            for { let i := 139 } lt(i, 169) { i := add(i, 4) } {
                halfBoard := or(shl(8, halfBoard), byte(sub(i, 136), word))
                index := add(index, 1)
            }

            word := calldataload(add(board.offset, 170))

            for { let i := 173 } lt(i, 203) { i := add(i, 4) } {
                halfBoard := or(shl(8, halfBoard), byte(sub(i, 170), word))
                index := add(index, 1)
            }

            word := calldataload(add(board.offset, 204))

            for { let i := 207 } lt(i, 237) { i := add(i, 4) } {
                halfBoard := or(shl(8, halfBoard), byte(sub(i, 204), word))
                index := add(index, 1)
            }

            word := calldataload(add(board.offset, 238))
            for { let i := 241 } lt(i, 271) { i := add(i, 4) } {
                halfBoard := or(shl(8, halfBoard), byte(sub(i, 238), word))
                index := add(index, 1)
            }
            mstore(add(stored, 0x40), halfBoard)
        }

        boards[id] = stored;
    }

    function updateResult(uint256 i, uint256 mod, bytes memory result, bytes storage stored, uint256 index)
        internal
        view
        returns (uint256 inc, uint256 sinc)
    {
        uint256 remainder = i % 4;
        if (remainder == mod) {
            result[i] = 0x7c;
        } else {
            result[i] = 0xe2;
            bytes1 value = stored[index];
            if (value == 0xa0 || value == 0xa1) result[++i] = 0x96;
            else result[++i] = 0x99;
            result[++i] = value;
            index++;
        }

        return (i, index);
    }

    function getBoard(bytes32 id) external view returns (string memory) {
        bytes storage stored = boards[id];
        bytes memory result = new bytes(271);
        uint256 index = 0;
        uint256 remainder = 0;

        for (uint256 i = 0; i < 271; i++) {
            remainder = i % 4;
            if (i < 33) {
                (i, index) = updateResult(i, 0, result, stored, index);

                if (i == 32) {
                    result[++i] = 0x0a;
                }
            } else if (i < 67) {
                (i, index) = updateResult(i, 2, result, stored, index);

                if (i == 66) {
                    result[++i] = 0x0a;
                }
            } else if (i < 101) {
                (i, index) = updateResult(i, 0, result, stored, index);

                if (i == 100) {
                    result[++i] = 0x0a;
                }
            } else if (i < 135) {
                (i, index) = updateResult(i, 2, result, stored, index);

                if (i == 134) {
                    result[++i] = 0x0a;
                }
            } else if (i < 169) {
                (i, index) = updateResult(i, 0, result, stored, index);

                if (i == 168) {
                    result[++i] = 0x0a;
                }
            } else if (i < 203) {
                (i, index) = updateResult(i, 2, result, stored, index);

                if (i == 202) {
                    result[++i] = 0x0a;
                }
            } else if (i < 237) {
                (i, index) = updateResult(i, 0, result, stored, index);

                if (i == 236) {
                    result[++i] = 0x0a;
                }
            } else if (i < 271) {
                (i, index) = updateResult(i, 2, result, stored, index);
            }
        }

        return string(result);
    }
}

/*
|♜|♞|♝|♛|♚|♝|♞|♜|
|♟|♟|♟|♟|♟|♟|♟|♟|
|■|□|■|□|■|□|■|□|
|□|■|□|■|□|■|□|■|
|■|□|■|□|■|□|■|□|
|□|■|□|■|□|■|□|■|
|♙|♙|♙|♙|♙|♙|♙|♙|
|♖|♘|♗|♕|♔|♗|♘|♖|




\x20\x20\x20\x20\x20\x20\x20\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\x0a
\x20\x20\x20\x20\x20\x20\x20\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\x0a
\x20\x20\x20\x20\x20\x20\x20\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\x0a
\x20\x20\x20\x20\x20\x20\x20\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\xe2\x96\xa1\x7c\xe2\x96\xa0\x7c\x0a
\x20\x20\x20\x20\x20\x20\x20\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\x0a
\x20\x20\x20\x20\x20\x20\x20\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\xe2\x99\x99\x7c\x0a
\x20\x20\x20\x20\x20\x20\x20\x7c\xe2\x99\x96\x7c\xe2\x99\x98\x7c\xe2\x99\x97\x7c\xe2\x99\x95\x7c\xe2\x99\x94\x7c\xe2\x99\x97\x7c\xe2\x99\x98\x7c\xe2\x99\x96\x7c


*/
