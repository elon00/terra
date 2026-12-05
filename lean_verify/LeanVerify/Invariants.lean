import LeanVerify.Transitions
namespace LeanVerify
def terraSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= terraMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
