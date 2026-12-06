import LeanVerify.Transitions
namespace LeanVerify
def spacetime_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spacetime_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
