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
        require(!_exists(crate.index), "Crate exist");

        crateIds.push(id);

        crate.index = crateIds.length;
        crate.size = size;
        crate.strength = strength;
    }

    function getCrate(uint256 id) external view returns (uint256 size, uint256 strength) {
        Crate memory crate = crates[id];

        require(_exists(crate.index), "Crate does not exist");

        return (crate.size, crate.strength);
    }

    function getCrateIds() external view returns (uint256[] memory) {
        return crateIds;
    }

    function deleteCrate(uint256 id) external {
        Crate storage crate = crates[id];
        require(_exists(crate.index), "Crate does not exist");

        crateIds[crate.index - 1] = crateIds[crateIds.length - 1];
        crateIds.pop();
        crate.index = 0;
    }

    function _exists(uint256 index) internal pure returns (bool) {
        return index != 0;
    }
}
