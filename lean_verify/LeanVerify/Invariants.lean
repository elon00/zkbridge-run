import LeanVerify.Transitions
namespace LeanVerify
def zkbridge_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkbridge_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
