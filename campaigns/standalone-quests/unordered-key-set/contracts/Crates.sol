// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./interfaces/ICrates.sol";

contract Crates is ICrates {
    struct Crate {
        uint256 size;
        uint256 strength;
    }

    mapping(uint256 => Crate) private crates;
    uint256[] private crateIds;
    mapping(uint256 => uint256) private cratePosition;

    function insertCrate(uint256 id, uint256 size, uint256 strength) external {
        require(cratePosition[id] == 0, "Crate does not exist");

        crates[id] = Crate(size, strength);
        crateIds.push(id);
        cratePosition[id] = crateIds.length;
    }

    function getCrate(uint256 id) external view returns (uint256 size, uint256 strength) {
        require(cratePosition[id] != 0, "Crate does not exist");

        Crate memory crate = crates[id];

        return (crate.size, crate.strength);
    }

    function getCrateIds() external view returns (uint256[] memory) {
        return crateIds;
    }

    function deleteCrate(uint256 id) external {
        require(cratePosition[id] != 0, "Crate does not exist");

        uint256 index = cratePosition[id] - 1;
        uint256 lastCrateId = crateIds[crateIds.length - 1];

        crateIds[index] = lastCrateId;
        cratePosition[lastCrateId] = index + 1;

        crateIds.pop();
        delete cratePosition[id];
    }
}
