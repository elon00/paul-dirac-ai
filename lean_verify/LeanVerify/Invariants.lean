import LeanVerify.Transitions
namespace LeanVerify
def paul_dirac_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paul_dirac_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
