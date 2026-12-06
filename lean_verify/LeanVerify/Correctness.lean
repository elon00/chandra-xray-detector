import LeanVerify.Security
namespace LeanVerify
theorem chandra_xray_detector_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chandra_xray_detectorMint st amt val = some st') :
    st'.totalSupply <= chandra_xray_detectorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chandra_xray_detectorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chandra_xray_detector_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chandra_xray_detectorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chandra_xray_detectorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
