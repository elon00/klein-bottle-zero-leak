import LeanVerify.Transitions
namespace LeanVerify
def klein_bottle_zero_leakSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= klein_bottle_zero_leakMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
