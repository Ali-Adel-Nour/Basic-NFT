// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {BasicNft} from "../src/BasicNft.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";

contract MintBasicNft is Script {

    string public constant TOKENURI =
        "ipfs://QmQ4ja3eshMH8mgEAYy4kqysJCtTaLb9Rstpi1qtWkecgH";

    function run() external {
       
        address mostRecentlyDeployed =0xEe6f69CdCe312917BCD7CAbF77871C84bF240699;

        mintNftOnContract(mostRecentlyDeployed);
    }

    function mintNftOnContract(address contractAddress) public {
        vm.startBroadcast();
        BasicNft(contractAddress).mintNft(TOKENURI);
        vm.stopBroadcast();
    }
}