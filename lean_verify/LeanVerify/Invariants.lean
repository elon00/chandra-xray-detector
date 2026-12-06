import LeanVerify.Transitions
namespace LeanVerify
def chandra_xray_detectorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chandra_xray_detectorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
