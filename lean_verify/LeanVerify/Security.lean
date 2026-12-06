import LeanVerify.Invariants
namespace LeanVerify
theorem grothx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : grothx_lensMint st amt val = none := by
  simp [grothx_lensMint, hLock]

theorem grothx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * grothx_lensUnitCostWei) : grothx_lensMint st amt val = none := by
  unfold grothx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem grothx_lens_zero_owner_rejected (st : ContractState) :
    grothx_lensAcceptOwner st 0 = none := by
  simp [grothx_lensAcceptOwner]
end LeanVerify
