// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./interfaces/IMineCart.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

contract MineCart { /* is IMineCart */
    address payable public worker1;
    address payable public worker2;
    uint256 public timePerMove;
    uint256 public expiration;

    uint256 public totalOres;
    uint256 public messageNum = 1;

    constructor(address payable _worker1, address payable _worker2, uint256 _timePerMove) payable {
        worker1 = _worker1;
        worker2 = _worker2;
        timePerMove = _timePerMove;
        expiration = block.timestamp + _timePerMove;
    }

    function isActive() public view returns (bool) {
        return block.timestamp < expiration;
    }

    function update(uint256 _totalOres, uint256 _messageNum, bytes memory _signature) external {
        require(msg.sender == worker1 || msg.sender == worker2, "Only workers can update");
        require(isActive(), "Mine cart is not active");

        bytes32 message =
            keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n", "84", address(this), _totalOres, _messageNum));

        address signer = ECDSA.recover(message, _signature);

        require((signer == worker1 || signer == worker2) && signer != msg.sender, "Invalid signature");

        totalOres = _totalOres;
        require(_messageNum > messageNum, "Message number must be greater than current message number");
        messageNum = ++_messageNum;
        if (totalOres >= 21) {
            expiration = block.timestamp;
            if (messageNum % 2 == 1) {
                worker2.transfer(address(this).balance);
            } else {
                worker1.transfer(address(this).balance);
            }

            return;
        }
        expiration = block.timestamp + timePerMove;
    }

    function load(uint256 _newOres) public {
        if (messageNum % 2 == 0) {
            require(msg.sender == worker2, "Only worker2 can load ores");
        } else {
            require(msg.sender == worker1, "Only worker1 can load ores");
        }

        require(_newOres > 0, "Ores must be greater than 0");
        require(_newOres <= 4, "Ores must be less than or equal to 3");

        require(isActive(), "Mine cart is not active");

        totalOres += _newOres;

        if (totalOres % 5 == 0) {
            totalOres -= 2;
        }

        if (totalOres >= 21) {
            // finished
            expiration = block.timestamp;
            if (messageNum % 2 == 0) {
                worker2.transfer(address(this).balance);
            } else {
                worker1.transfer(address(this).balance);
            }

            return;
        }
        messageNum++;

        expiration = block.timestamp + timePerMove;
    }

    function timeOut() external {
        require(block.timestamp >= expiration, "Mine cart is not expired");

        if (messageNum % 2 == 0) {
            worker1.transfer(address(this).balance);
        } else {
            worker2.transfer(address(this).balance);
        }
    }
}
