import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_flashloan_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_flashloan_sdkMint st amt val = none := by
  simp [qmoosa_flashloan_sdkMint, hLock]

theorem qmoosa_flashloan_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_flashloan_sdkUnitCostWei) : qmoosa_flashloan_sdkMint st amt val = none := by
  unfold qmoosa_flashloan_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_flashloan_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_flashloan_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_flashloan_sdkAcceptOwner]
end LeanVerify
