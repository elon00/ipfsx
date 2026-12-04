import LeanVerify.Invariants
namespace LeanVerify
theorem ipfsx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ipfsxMint st amt val = none := by
  simp [ipfsxMint, hLock]

theorem ipfsx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ipfsxUnitCostWei) : ipfsxMint st amt val = none := by
  unfold ipfsxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ipfsx_zero_owner_rejected (st : ContractState) :
    ipfsxAcceptOwner st 0 = none := by
  simp [ipfsxAcceptOwner]
end LeanVerify
