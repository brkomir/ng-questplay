// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./interfaces/IERC165.sol";
import "./interfaces/IERC721.sol";
import "./interfaces/IERC721Metadata.sol";
import "./interfaces/IERC721TokenReceiver.sol";

/**
 * @dev ERC-721 token contract.
 */
contract Amulet is IERC721, IERC721Metadata {
    address public owner;
    mapping(address => uint256) public balances;
    mapping(uint256 => address) public owners;
    mapping(uint256 => address) public approvals;
    mapping(address => mapping(address => bool)) public operators;

    uint256 tokenId;

    constructor() {
        owner = msg.sender;
    }

    function name() external pure returns (string memory) {
        return "Amulet";
    }

    function symbol() external pure returns (string memory) {
        return "AMULET";
    }

    function tokenURI(uint256 _tokenId) external view returns (string memory) {
        require(ownerOf(_tokenId) != address(0), "Invalid token");

        return string(abi.encodePacked("https://sampleuri1.com"));
    }

    function mint(address _to, string calldata) external returns (uint256 id) {
        require(msg.sender == owner, "Only owner can mint");

        id = tokenId++;

        balances[_to] += 1;
        owners[id] = _to;

        emit Transfer(address(0), _to, id);
    }

    function balanceOf(address _owner) external view returns (uint256) {
        require(_owner != address(0), "Invalid address");

        return balances[_owner];
    }

    function ownerOf(uint256 _tokenId) public view returns (address) {
        address _owner = owners[_tokenId];
        require(_owner != address(0), "Invalid token");

        return _owner;
    }

    function supportsInterface(bytes4 _interfaceId) external pure returns (bool) {
        return _interfaceId == type(IERC165).interfaceId || _interfaceId == type(IERC721).interfaceId
            || _interfaceId == type(IERC721Metadata).interfaceId;
    }

    function safeTransferFrom(address _from, address _to, uint256 _tokenId, bytes calldata data) external override {
        transferFrom(_from, _to, _tokenId);

        if (_to.code.length > 0) {
            require(
                type(IERC721TokenReceiver).interfaceId
                    == IERC721TokenReceiver(_to).onERC721Received(_from, _from, _tokenId, data)
            );
        }
    }

    function safeTransferFrom(address _from, address _to, uint256 _tokenId) external override {
        transferFrom(_from, _to, _tokenId);

        if (_to.code.length > 0) {
            require(
                type(IERC721TokenReceiver).interfaceId
                    == IERC721TokenReceiver(_to).onERC721Received(_from, _from, _tokenId, "")
            );
        }
    }

    function transferFrom(address _from, address _to, uint256 _tokenId) public override {
        require(_to != address(0), "Invalid address");
        require(
            msg.sender == _from || approvals[_tokenId] == msg.sender || operators[_from][msg.sender], "Unauthorized"
        );
        require(ownerOf(_tokenId) == _from, "Invalid token");

        balances[_from] -= 1;
        balances[_to] += 1;
        owners[_tokenId] = _to;

        approvals[_tokenId] = address(0);

        emit Transfer(_from, _to, _tokenId);
    }

    function approve(address _approved, uint256 _tokenId) external override {
        require(ownerOf(_tokenId) == msg.sender, "Unauthorized");

        approvals[_tokenId] = _approved;

        emit Approval(msg.sender, _approved, _tokenId);
    }

    function setApprovalForAll(address _operator, bool _approved) external override {
        require(_operator != address(0), "Invalid address");

        operators[msg.sender][_operator] = _approved;

        emit ApprovalForAll(msg.sender, _operator, _approved);
    }

    function getApproved(uint256 _tokenId) external view override returns (address) {
        return approvals[_tokenId];
    }

    function isApprovedForAll(address _owner, address _operator) external view override returns (bool) {
        return operators[_owner][_operator];
    }
}
