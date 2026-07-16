// SPDX-License-Identifier: MIT


pragma solidity ^0.8.10;

import "forge-std/Script.sol";
import "../src/BasicNft.sol";

contract DeployBasicNft is Script {
    function run() public returns (BasicNft) {
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerKey);
        BasicNft basicNft = new BasicNft();
        vm.stopBroadcast();
        return basicNft;
    }
}
