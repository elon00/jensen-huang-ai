import LeanVerify.Transitions
namespace LeanVerify
def jensen_huang_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= jensen_huang_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
