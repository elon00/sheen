import LeanVerify.Transitions
namespace LeanVerify
def sheenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sheenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
