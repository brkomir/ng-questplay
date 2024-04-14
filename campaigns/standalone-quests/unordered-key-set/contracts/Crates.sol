// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./interfaces/ICrates.sol";

contract Crates is ICrates {
    struct Crate {
        uint256 index;
        uint256 size;
        uint256 strength;
    }

    mapping(uint256 => Crate) private crates;
    uint256[] private crateIds;

    function insertCrate(uint256 id, uint256 size, uint256 strength) external {
        Crate storage crate = crates[id];
        require(crate.index == 0, "Crate exist");

        crateIds.push(id);

        uint256 index = crateIds.length;
        crate.index = index;
        crate.size = size;
        crate.strength = strength;
    }

    function getCrate(uint256 id) external view returns (uint256 size, uint256 strength) {
        Crate memory crate = crates[id];

        require(crate.index != 0, "Crate does not exist");

        return (crate.size, crate.strength);
    }

    function getCrateIds() external view returns (uint256[] memory) {
        return crateIds;
    }

    function deleteCrate(uint256 id) external {
        uint256 crateIndex = crates[id].index;
        require(crateIndex != 0, "Crate does not exist");

        delete crates[id];

        uint256 lastIndex = crateIds.length - 1;

        crateIds[crateIndex - 1] = crateIds[lastIndex];
        crateIds.pop();
    }
}
