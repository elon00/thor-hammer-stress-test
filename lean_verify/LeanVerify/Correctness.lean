import LeanVerify.Security
namespace LeanVerify
theorem thor_hammer_stress_test_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : thor_hammer_stress_testMint st amt val = some st') :
    st'.totalSupply <= thor_hammer_stress_testMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold thor_hammer_stress_testMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem thor_hammer_stress_test_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : thor_hammer_stress_testMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold thor_hammer_stress_testMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
