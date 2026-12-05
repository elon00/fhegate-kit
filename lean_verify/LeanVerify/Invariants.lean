import LeanVerify.Transitions
namespace LeanVerify
def fhegate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fhegate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
