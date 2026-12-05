import LeanVerify.Transitions
namespace LeanVerify
def elox_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elox_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
