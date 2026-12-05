import LeanVerify.Transitions
namespace LeanVerify
def actorx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= actorx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
