-- Grounded in thor-hammer-stress-test (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thor_hammer_stress_testUnitCostWei : Nat := 100000
def thor_hammer_stress_testMaxCap : Nat := 10000
def thor_hammer_stress_testDecimals : Nat := 18
inductive ThorHammerStressTestErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
