// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testMintAndTransfer() public {
        PortfolioNFT n=new PortfolioNFT(); address alice=makeAddr("alice"); address bob=makeAddr("bob");
        uint256 a=n.mint(alice); uint256 b=n.mint(alice); assertTrue(a!=b);
        vm.prank(alice); n.transferFrom(alice,bob,a); assertEq(n.ownerOf(a),bob); assertEq(n.ownerOf(b),alice);
        vm.prank(bob); vm.expectRevert(); n.mint(bob);
    }
}
