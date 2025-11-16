// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/Token.sol";

contract TokenTest is Test {
  Token token;
  
  address public owner = makeAddr("owner");
  address public user = makeAddr("user");
  address public minter = makeAddr("minter");

  function setUp() public {
    vm.prank(owner);
    token = new Token("TokenX", "TKX", minter);
  }

  function testMintByOwner() public {
    uint256 amount = 1000;

    vm.prank(owner);
    token.mint(owner, amount);

    assertEq(token.balanceOf(owner), amount);
  }

  function testMintByUser() public {
    uint256 amount = 1000;

    vm.prank(user);
    vm.expectRevert();
    token.mint(user, amount);
  }

  function testMintByMinter() public {
    uint256 amount = 1000;

    vm.prank(minter);
    token.mintByMinter(user, amount);

    assertEq(token.balanceOf(user), amount);
  }
}
