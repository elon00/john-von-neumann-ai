import LeanVerify.Transitions
namespace LeanVerify
def john_von_neumann_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= john_von_neumann_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
