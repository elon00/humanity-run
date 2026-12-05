import LeanVerify.Invariants
namespace LeanVerify
theorem humanity_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : humanity_runMint st amt val = none := by
  simp [humanity_runMint, hLock]

theorem humanity_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * humanity_runUnitCostWei) : humanity_runMint st amt val = none := by
  unfold humanity_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem humanity_run_zero_owner_rejected (st : ContractState) :
    humanity_runAcceptOwner st 0 = none := by
  simp [humanity_runAcceptOwner]
end LeanVerify
