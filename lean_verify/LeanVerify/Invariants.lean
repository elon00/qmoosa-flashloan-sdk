import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_flashloan_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_flashloan_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
