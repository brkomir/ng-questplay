// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./interfaces/IERC721.sol";
import "./interfaces/IAmuletPouch.sol";

/**
 * @dev ERC-721 Token Receiver token contract.
 */
contract AmuletPouch is IAmuletPouch {
    IERC721 public amulet;

    uint256 public totalMembers;
    mapping(address => bool) public members;

    uint256 requrestId;

    mapping(uint256 => address) public requestIdToMember;
    mapping(uint256 => uint256) public requrestIdToToken;
    mapping(uint256 => uint256) public reqeustIdVotes;

    mapping(address => mapping(uint256 => bool)) public memberVotes;

    constructor(address _amulet) {
        amulet = IERC721(_amulet);
    }

    function onERC721Received(address _operator, address _from, uint256 _tokenId, bytes calldata _data)
        external
        override
        returns (bytes4 retval)
    {
        require(msg.sender == address(amulet), "Invalid token");

        members[_from] = true;
        totalMembers++;

        retval = type(IERC721TokenReceiver).interfaceId;

        if (_data.length != 0) {
            uint256 withdrawId = abi.decode(_data, (uint256));

            requestIdToMember[requrestId] = _from;
            requrestIdToToken[requrestId] = withdrawId;

            reqeustIdVotes[requrestId]++;
            memberVotes[_from][requrestId] = true;

            emit WithdrawRequested(_from, withdrawId, requrestId);

            requrestId++;
        }
    }

    function isMember(address _user) external view override returns (bool) {
        return members[_user];
    }

    function withdrawRequest(uint256 _requestId) external view override returns (address, uint256) {
        return (requestIdToMember[_requestId], requrestIdToToken[_requestId]);
    }

    function numVotes(uint256 _requestId) external view override returns (uint256) {
        return reqeustIdVotes[_requestId];
    }

    function voteFor(uint256 _requestId) external override {
        require(members[msg.sender], "Not a member");
        require(!memberVotes[msg.sender][_requestId], "Already voted");
        require(reqeustIdVotes[_requestId] > 0, "non existent request");

        reqeustIdVotes[_requestId]++;
        memberVotes[msg.sender][_requestId] = true;
    }

    function withdraw(uint256 _requestId) external override {
        require(requestIdToMember[_requestId] == msg.sender, "Not the requester");

        uint256 votesCount = reqeustIdVotes[_requestId];

        require(votesCount >= totalMembers / 2, "Not enough votes");

        amulet.safeTransferFrom(address(this), requestIdToMember[_requestId], requrestIdToToken[_requestId]);
    }
}
