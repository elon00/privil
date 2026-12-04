import LeanVerify.Transitions
namespace LeanVerify
def privilSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= privilMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
