// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

library LibMap {
    struct MapStorage {
        mapping(string => string) paths;
        string currentLocation;
    }

    bytes32 public constant MAP_STORAGE_POSITION = keccak256("libmap.storage.posotion");

    /// @notice Adds the path `from -> to` to the set of known paths.
    function addPath(string memory from, string memory to) internal {
        // IMPLEMENT THIS
        MapStorage storage _storage = _loadFromStorage();
        _storage.paths[from] = to;

        if (!_isInitialized(_storage)) {
            _initialize(_storage);
        }
    }

    /// @notice If the path `currentLocation() -> to` is known, sets current location as `to` and returns true.
    /// If path is not known, returns false.
    function travel(string memory to) internal returns (bool success) {
        // IMPLEMENT THIS
        MapStorage storage _storage = _loadFromStorage();

        if (!_isInitialized(_storage)) {
            _initialize(_storage);
        }

        string memory current = currentLocation();
        string memory destination = _storage.paths[current];

        if (keccak256(abi.encodePacked(destination)) == keccak256(abi.encodePacked(to))) {
            _storage.currentLocation = to;
            success = true;
        }
    }

    /// @notice Returns current location.
    /// Initially set to "harbor".
    function currentLocation() internal view returns (string memory) {
        MapStorage storage _storage = _loadFromStorage();

        if (!_isInitialized(_storage)) {
            return "harbor";
        }

        return _storage.currentLocation;
    }

    function _isInitialized(MapStorage storage _storage) private view returns (bool) {
        return bytes(_storage.currentLocation).length > 0;
    }

    function _initialize(MapStorage storage _storage) private {
        _storage.currentLocation = "harbor";
    }

    function _loadFromStorage() private pure returns (MapStorage storage _storage) {
        bytes32 slot = MAP_STORAGE_POSITION;
        assembly {
            _storage.slot := slot
        }
    }
}
