import LeanVerify.Transitions
namespace LeanVerify
def nanopay_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nanopay_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
