// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import { MockUSDC } from "./MockUSDC.sol";

contract DevUSDC is MockUSDC {
    constructor(address initialOwner) MockUSDC(initialOwner) { }
}
