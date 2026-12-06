import LeanVerify.Correctness
namespace LeanVerify
def chandra_xray_detectorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chandra_xray_detectorMint chandra_xray_detectorInit 2 (2 * chandra_xray_detectorUnitCostWei)).isSome = true := by decide
example : chandra_xray_detectorMint { chandra_xray_detectorInit with locked := 2 } 1 chandra_xray_detectorUnitCostWei = none := by decide
example : chandra_xray_detectorAcceptOwner chandra_xray_detectorInit 0 = none := by decide
end LeanVerify
