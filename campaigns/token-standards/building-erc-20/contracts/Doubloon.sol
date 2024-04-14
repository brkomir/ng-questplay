// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./interfaces/IERC20.sol";

/**
 * @dev ERC-20 token contract.
 */
contract Doubloon is IERC20 {
    uint256 supply;
    mapping(address => uint256) balances;
    mapping(address => mapping(address => uint256)) allowances;

    address public owner;

    constructor(uint256 _supply) {
        supply = _supply;
        balances[msg.sender] = _supply;

        owner = msg.sender;
    }

    function name() external view returns (string memory) {
        return "Doubloon";
    }

    function symbol() external view returns (string memory) {
        return "DBL";
    }

    function totalSupply() external view override returns (uint256) {
        return supply;
    }

    function balanceOf(address _account) external view override returns (uint256) {
        return balances[_account];
    }

    function transfer(address _to, uint256 _amount) external override returns (bool) {
        require(balances[msg.sender] >= _amount, "Insufficient balance");

        balances[msg.sender] -= _amount;
        balances[_to] += _amount;

        emit Transfer(msg.sender, _to, _amount);

        return true;
    }

    function allowance(address _owner, address _spender) external view override returns (uint256) {
        return allowances[_owner][_spender];
    }

    function approve(address _spender, uint256 _amount) external override returns (bool) {
        allowances[msg.sender][_spender] = _amount;

        emit Approval(msg.sender, _spender, _amount);

        return true;
    }

    function transferFrom(address _from, address _to, uint256 _amount) external override returns (bool) {
        require(balances[_from] >= _amount, "Insufficient balance");
        require(allowances[_from][msg.sender] >= _amount, "Insufficient allowance");

        balances[_from] -= _amount;
        balances[_to] += _amount;
        allowances[_from][msg.sender] -= _amount;

        emit Transfer(_from, _to, _amount);

        return true;
    }
}
