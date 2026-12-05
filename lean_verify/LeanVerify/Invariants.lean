import LeanVerify.Transitions
namespace LeanVerify
def humanity_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= humanity_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
