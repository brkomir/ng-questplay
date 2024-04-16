// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol";

contract UltimateSuitV2 is ERC721Upgradeable {
    event Detonate(uint256 bombId);

    enum Status {
        CONFIRMED_BY_A,
        CONFIRMED_BY_B,
        LAUNCHED,
        DETONATED
    }

    struct BombStats {
        address target;
        uint256 damage;
        Status status;
    }

    address private pilotA;
    address private pilotB;

    uint256 public bombCount;
    mapping(uint256 => BombStats) private bombStats;
    // addded mapping to keep track of transfers left
    mapping(uint256 => uint8) private transfersLeft;

    uint8 constant TRANSFERS = 3;

    modifier isPilot(address _address) {
        require(_address == pilotA || _address == pilotB, "Not a pilot");
        _;
    }

    modifier isUnconfirmed(uint256 _bombId, address _pilot) {
        require(_bombId < bombCount, "Bomb not initialized");

        Status expectedStatus = msg.sender == pilotA ? Status.CONFIRMED_BY_B : Status.CONFIRMED_BY_A;
        require(bombStats[_bombId].status == expectedStatus, "msg.sender already confirmed bomb");

        _;
    }

    function initialize(address _pilotA, address _pilotB) external initializer {
        super.__ERC721_init("Ultimate Suit", "SUIT");

        pilotA = _pilotA;
        pilotB = _pilotB;
    }

    function createBomb(address _initialTarget, uint256 _damage) public isPilot(msg.sender) returns (uint256 bombId) {
        _mint(address(this), bombCount);
        BombStats storage stats = bombStats[bombCount];
        stats.target = _initialTarget;
        stats.damage = _damage;
        stats.status = msg.sender == pilotA ? Status.CONFIRMED_BY_A : Status.CONFIRMED_BY_B;

        return bombCount++;
    }

    function confirmBomb(uint256 bombId) public isPilot(msg.sender) isUnconfirmed(bombId, msg.sender) {
        bombStats[bombId].status = Status.LAUNCHED;
        transfersLeft[bombId] = TRANSFERS;
        // bombStats[bombId].transfersLeft = TRANSFERS;
        _transfer(address(this), bombStats[bombId].target, bombId);
    }

    function getPilots() external view returns (address, address) {
        return (pilotA, pilotB);
    }

    function _transfer(address from, address to, uint256 bombId) internal override {
        require(bombStats[bombId].status != Status.DETONATED, "Bomb already detonated");

        transfersLeft[bombId]--;
        if (transfersLeft[bombId] == 0) {
            emit Detonate(bombId);
            bombStats[bombId].status = Status.DETONATED;
        }
        super._transfer(from, to, bombId);
    }
}
