// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./interfaces/ICrates.sol";

contract Crates is ICrates {
    struct Crate {
        uint256 index;
        uint128 size;
        uint128 strength;
    }

    mapping(uint256 => Crate) private crates;
    uint256[] private crateIds;

    function insertCrate(uint256 id, uint256 size, uint256 strength) external {
        require(!_exists(id), "Crate exist");

        crateIds.push(id);

        crates[id] = Crate({index: crateIds.length, size: uint128(size), strength: uint128(strength)});
    }

    function getCrate(uint256 id) external view returns (uint256 size, uint256 strength) {
        require(_exists(id), "Crate does not exist");

        Crate memory crate = crates[id];

        return (crate.size, crate.strength);
    }

    function getCrateIds() external view returns (uint256[] memory) {
        return crateIds;
    }

    function deleteCrate(uint256 id) external {
        uint256 length = crateIds.length;
        require(length > 0, "No crates");

        uint256 index = crates[id].index;

        if (index - 1 != length - 1) {
            crateIds[index - 1] = crateIds[length - 1];
        }

        crateIds.pop();
        crates[id].index = 0;
    }

    function _exists(uint256 id) public view returns (bool) {
        if (crateIds.length == 0) {
            return false;
        }

        return crates[id].index != 0;
    }
}
