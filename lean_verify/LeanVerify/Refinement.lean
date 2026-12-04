import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_flashloan_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_flashloan_sdkMint qmoosa_flashloan_sdkInit 2 (2 * qmoosa_flashloan_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_flashloan_sdkMint { qmoosa_flashloan_sdkInit with locked := 2 } 1 qmoosa_flashloan_sdkUnitCostWei = none := by decide
example : qmoosa_flashloan_sdkAcceptOwner qmoosa_flashloan_sdkInit 0 = none := by decide
end LeanVerify
