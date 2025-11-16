// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {UUPSUpgradeable} from "openzeppelin-contracts-upgradeable/contracts/proxy/utils/UUPSUpgradeable.sol";
import {OwnableUpgradeable} from "openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol";
import {ReentrancyGuard} from "openzeppelin-contracts/contracts/utils/ReentrancyGuard.sol";

contract Vault is ReentrancyGuard, OwnableUpgradeable, UUPSUpgradeable {
  IERC20 public token;
  mapping(address => uint256) public balances;

  event Deposit(address indexed user, uint256 amount);
  event Withdraw(address indexed user, uint256 amount);

  error UnsupportedToken();
  error AmountMustBeGreaterThanZero();

  constructor() {
    _disableInitializers();
  }

  function initialize(address tokenAddress) external initializer {
    __Ownable_init(msg.sender);
    token = IERC20(tokenAddress);
  }

  function deposit(address source, uint256 amount) external {
    if (source != address(token)) revert UnsupportedToken();
    if (amount == 0) revert AmountMustBeGreaterThanZero();

    IERC20(source).transferFrom(msg.sender, address(this), amount);
    balances[msg.sender] += amount;

    emit Deposit(msg.sender, amount);
  }

  function withdraw(uint256 amount) external {
    if (amount == 0) revert AmountMustBeGreaterThanZero();
    if (balances[msg.sender] < amount) revert AmountMustBeGreaterThanZero();

    balances[msg.sender] -= amount;
    token.transfer(msg.sender, amount);

    emit Withdraw(msg.sender, amount);
  }

  function balanceOf(address user) external view returns (uint256) {
    return balances[user];
  }

  function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
}
