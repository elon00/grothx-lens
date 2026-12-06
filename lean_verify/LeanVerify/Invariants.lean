import LeanVerify.Transitions
namespace LeanVerify
def grothx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= grothx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
