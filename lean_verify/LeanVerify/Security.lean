import LeanVerify.Invariants
namespace LeanVerify
theorem bufferx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bufferx_runMint st amt val = none := by
  simp [bufferx_runMint, hLock]

theorem bufferx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bufferx_runUnitCostWei) : bufferx_runMint st amt val = none := by
  unfold bufferx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem bufferx_run_zero_owner_rejected (st : ContractState) :
    bufferx_runAcceptOwner st 0 = none := by
  simp [bufferx_runAcceptOwner]
end LeanVerify
