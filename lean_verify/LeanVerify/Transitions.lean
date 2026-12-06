import LeanVerify.State
namespace LeanVerify
def thor_hammer_stress_testMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * thor_hammer_stress_testUnitCostWei then none
  else if st.totalSupply + amount > thor_hammer_stress_testMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def thor_hammer_stress_testAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
