import LeanVerify.Transitions
namespace LeanVerify
def tum_conway_invariant_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_conway_invariant_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
