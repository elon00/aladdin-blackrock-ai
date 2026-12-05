import LeanVerify.Transitions
namespace LeanVerify
def aladdin_blackrock_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aladdin_blackrock_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
