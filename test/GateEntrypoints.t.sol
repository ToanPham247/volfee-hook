// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

import {VolAdaptiveFeeTest} from "./VolAdaptiveFee.t.sol";
import {VolFeeLauncherTest} from "./VolFeeLauncher.t.sol";

/// @title Open-World v2 canonical gate entrypoints
/// @notice The Programmable v2 authoring profile requires the Foundry test tree to expose the
///         `testSimulation` and `testDeployment` gate names. Each gate delegates to an existing,
///         already-passing, offline (non-fork) scenario so the required names resolve to real
///         coverage rather than new behaviour:
///           - testSimulation -> a full sequence of two-sided exact-input swaps that drives the
///                               hook's volatility-adaptive LP fee above its base and keeps it
///                               within [min,max] (VolAdaptiveFeeTest volatility scenario).
///           - testDeployment -> the atomic single-transaction deploy-and-launch happy path that
///                               initialises the canonical pool, binds the hook to the launched
///                               token and proves first-trade solvency (VolFeeLauncherTest
///                               atomic-tradable scenario).
///         These are thin, honest aliases over proven coverage; no new assertions are introduced.
contract SimulationGate is VolAdaptiveFeeTest {
    function testSimulation() public {
        test_volatility_raisesFee();
    }
}

contract DeploymentGate is VolFeeLauncherTest {
    function testDeployment() public {
        test_launch_atomic_tradable();
    }
}
