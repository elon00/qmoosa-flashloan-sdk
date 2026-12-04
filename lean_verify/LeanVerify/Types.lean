-- Grounded in qmoosa-flashloan-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_flashloan_sdkUnitCostWei : Nat := 100000
def qmoosa_flashloan_sdkMaxCap : Nat := 10000
def qmoosa_flashloan_sdkDecimals : Nat := 18
inductive QmoosaFlashloanSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
