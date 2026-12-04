import LeanVerify.Transitions
namespace LeanVerify
def raylSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= raylMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
