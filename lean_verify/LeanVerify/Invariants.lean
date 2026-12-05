import LeanVerify.Transitions
namespace LeanVerify
def diffpriv_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= diffpriv_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
