import LeanVerify.Transitions
namespace LeanVerify
def spacetime_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spacetime_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
