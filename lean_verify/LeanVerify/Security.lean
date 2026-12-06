import LeanVerify.Invariants
namespace LeanVerify
theorem chandra_xray_detector_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chandra_xray_detectorMint st amt val = none := by
  simp [chandra_xray_detectorMint, hLock]

theorem chandra_xray_detector_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chandra_xray_detectorUnitCostWei) : chandra_xray_detectorMint st amt val = none := by
  unfold chandra_xray_detectorMint
  simp [Nat.not_le_of_lt hUnder]

theorem chandra_xray_detector_zero_owner_rejected (st : ContractState) :
    chandra_xray_detectorAcceptOwner st 0 = none := by
  simp [chandra_xray_detectorAcceptOwner]
end LeanVerify
