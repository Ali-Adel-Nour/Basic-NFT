// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {DeployMoodNft} from "../script/DeployMoodNft.s.sol";
import {Test, console} from "forge-std/Test.sol";

contract DeployMoodNftTest is Test {
    DeployMoodNft public deployer;

    function setUp() public {
        deployer = new DeployMoodNft();
    }

    function testConvertSvgToUri() public view {
        // A simple test SVG
        string memory svg = '<svg xmlns="http://www.w3.org/2000/svg" width="500" height="500"><text x="0" y="15" fill="black">Hi!</text></svg>';
        
        // The expected base64 encoded URI for the test SVG
        string memory expectedUri = "data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI1MDAiIGhlaWdodD0iNTAwIj48dGV4dCB4PSIwIiB5PSIxNSIgZmlsbD0iYmxhY2siPkhpITwvdGV4dD48L3N2Zz4=";
        
        string memory actualUri = deployer.svgToImageURI(svg);
        
        assertEq(keccak256(abi.encodePacked(actualUri)), keccak256(abi.encodePacked(expectedUri)));
    }
}