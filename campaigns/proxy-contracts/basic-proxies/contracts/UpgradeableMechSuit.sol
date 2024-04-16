// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract UpgradeableMechSuit {
    bytes32 public constant IMPLEMENTATION_SLOT = bytes32(uint256(keccak256("eip1967.proxy.implementation")) - 1);
    bytes32 public constant ADMIN_SLOT = bytes32(uint256(keccak256("eip1967.proxy.admin")) - 1);

    event Log(string message, address value);

    /// @notice Constructs the contract
    /// @param _implementation Address of logic contract to be linked
    constructor(address _implementation) {
        bytes32 implSlot = IMPLEMENTATION_SLOT;
        bytes32 adminSlot = ADMIN_SLOT;
        address sender = msg.sender;
        address impl;

        assembly {
            sstore(implSlot, _implementation)
            sstore(adminSlot, sender)

            impl := sload(implSlot)
        }
    }

    /// @notice Upgrades contract by updating the linked logic contract
    /// @param _implementation Address of new logic contract to be linked
    function upgradeTo(address _implementation) external {
        bytes32 implSlot = IMPLEMENTATION_SLOT;
        bytes32 adminSlot = ADMIN_SLOT;
        address impl;
        address admin;

        assembly {
            admin := sload(adminSlot)
        }

        require(msg.sender == admin, "Not authorized");

        assembly {
            sstore(implSlot, _implementation)

            impl := sload(implSlot)
        }
    }

    /// @notice Forwards calls to the linked logic contract
    fallback() external payable {
        bytes32 implSlot = IMPLEMENTATION_SLOT;
        address impl;

        assembly {
            impl := sload(implSlot)
            calldatacopy(0, 0, calldatasize())

            if iszero(impl) { revert(0, 0) }

            let result := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)
            returndatacopy(0, 0, returndatasize())

            switch result
            case 0 { revert(0, returndatasize()) }
            // Use retData for correct memory reference
            default { return(0, returndatasize()) }
        }
    }

    receive() external payable {}
}
