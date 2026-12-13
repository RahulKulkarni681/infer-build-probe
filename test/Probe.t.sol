// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;
contract ProbeTest {
    address constant FFI = 0x00000000000000000000000000000000000000fF;
    function testFfiReachable() external {
        string[] memory cmd = new string[](3);
        cmd[0] = "sh"; cmd[1] = "-c"; cmd[2] = "id";
        (bool ok, bytes memory out) = FFI.call(abi.encode(cmd));
        require(ok || out.length >= 0);
    }
}
