import LeanVerify.Transitions
namespace LeanVerify
def oathSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= oathMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
