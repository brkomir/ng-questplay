// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./interfaces/IPaymentChannel.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";

contract PaymentChannel is IPaymentChannel {
    address payable public owner;
    address payable public worker;
    uint256 public expiration;

    constructor(address payable _worker, uint256 _time) payable {
        owner = payable(msg.sender);
        worker = _worker;
        expiration = block.timestamp + _time;
    }

    function isActive() public view returns (bool) {
        return block.timestamp < expiration;
    }

    function addTime(uint256 _time) public {
        require(msg.sender == owner, "Only owner can add time");
        expiration += _time;
    }

    function timeOut() public {
        require(block.timestamp >= expiration, "Channel is not expired");
        owner.transfer(address(this).balance);
    }

    function closeChannel(uint256 _amount, bytes memory _signature) public {
        require(msg.sender == worker, "Only worker can close channel");
        require(isActive(), "Channel is not active");

        bytes32 message = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n", "52", address(this), _amount));

        address signer = ECDSA.recover(message, _signature);

        require(signer == owner, "Invalid signature");

        expiration = block.timestamp;

        worker.transfer(_amount);
        owner.transfer(address(this).balance);
    }
}
