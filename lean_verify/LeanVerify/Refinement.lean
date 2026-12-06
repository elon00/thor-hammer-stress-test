import LeanVerify.Correctness
namespace LeanVerify
def thor_hammer_stress_testInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thor_hammer_stress_testMint thor_hammer_stress_testInit 2 (2 * thor_hammer_stress_testUnitCostWei)).isSome = true := by decide
example : thor_hammer_stress_testMint { thor_hammer_stress_testInit with locked := 2 } 1 thor_hammer_stress_testUnitCostWei = none := by decide
example : thor_hammer_stress_testAcceptOwner thor_hammer_stress_testInit 0 = none := by decide
end LeanVerify
