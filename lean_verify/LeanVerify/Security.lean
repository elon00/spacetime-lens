import LeanVerify.Invariants
namespace LeanVerify
theorem spacetime_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spacetime_lensMint st amt val = none := by
  simp [spacetime_lensMint, hLock]

theorem spacetime_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spacetime_lensUnitCostWei) : spacetime_lensMint st amt val = none := by
  unfold spacetime_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem spacetime_lens_zero_owner_rejected (st : ContractState) :
    spacetime_lensAcceptOwner st 0 = none := by
  simp [spacetime_lensAcceptOwner]
end LeanVerify
