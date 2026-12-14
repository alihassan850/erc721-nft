// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
contract PortfolioNFT is ERC721, Ownable {
    uint256 public nextId;
    constructor() ERC721("Portfolio NFT","PNFT") Ownable(msg.sender) {}
    function mint(address to) external onlyOwner returns(uint256 id) { id=++nextId; _safeMint(to,id); }
}
