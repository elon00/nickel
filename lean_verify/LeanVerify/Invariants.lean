import LeanVerify.Transitions
namespace LeanVerify
def nickelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nickelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
