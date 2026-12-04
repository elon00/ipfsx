import LeanVerify.Transitions
namespace LeanVerify
def ipfsxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ipfsxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
