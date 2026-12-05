import LeanVerify.Transitions
namespace LeanVerify
def tadexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tadexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
