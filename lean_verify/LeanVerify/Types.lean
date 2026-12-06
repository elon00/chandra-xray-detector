-- Grounded in chandra-xray-detector (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chandra_xray_detectorUnitCostWei : Nat := 100000
def chandra_xray_detectorMaxCap : Nat := 10000
def chandra_xray_detectorDecimals : Nat := 18
inductive ChandraXrayDetectorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
