import LeanVerify.Invariants
namespace LeanVerify
theorem thor_hammer_stress_test_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thor_hammer_stress_testMint st amt val = none := by
  simp [thor_hammer_stress_testMint, hLock]

theorem thor_hammer_stress_test_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thor_hammer_stress_testUnitCostWei) : thor_hammer_stress_testMint st amt val = none := by
  unfold thor_hammer_stress_testMint
  simp [Nat.not_le_of_lt hUnder]

theorem thor_hammer_stress_test_zero_owner_rejected (st : ContractState) :
    thor_hammer_stress_testAcceptOwner st 0 = none := by
  simp [thor_hammer_stress_testAcceptOwner]
end LeanVerify
