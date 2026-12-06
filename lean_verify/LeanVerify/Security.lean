import LeanVerify.Invariants
namespace LeanVerify
theorem zkbridge_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkbridge_runMint st amt val = none := by
  simp [zkbridge_runMint, hLock]

theorem zkbridge_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkbridge_runUnitCostWei) : zkbridge_runMint st amt val = none := by
  unfold zkbridge_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkbridge_run_zero_owner_rejected (st : ContractState) :
    zkbridge_runAcceptOwner st 0 = none := by
  simp [zkbridge_runAcceptOwner]
end LeanVerify
