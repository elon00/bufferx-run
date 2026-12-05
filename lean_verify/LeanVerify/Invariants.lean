import LeanVerify.Transitions
namespace LeanVerify
def bufferx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bufferx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
