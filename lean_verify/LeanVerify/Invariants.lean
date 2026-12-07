import LeanVerify.Transitions
namespace LeanVerify
def fenrir_chain_breakerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fenrir_chain_breakerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
