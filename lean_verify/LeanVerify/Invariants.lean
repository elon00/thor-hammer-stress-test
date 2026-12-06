import LeanVerify.Transitions
namespace LeanVerify
def thor_hammer_stress_testSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thor_hammer_stress_testMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
