// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import {Token} from "./Token.sol";

contract Factory {
  event TokenCreated(address tokenAddress);

  function createToken(
    string memory name,
    string memory symbol,
    address mint_role 
  ) external returns (address) {
    Token token = new Token(name, symbol, mint_role);
    emit TokenCreated(address(token));
    return address(token);
  }
}
