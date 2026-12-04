import LeanVerify.Invariants
namespace LeanVerify
theorem routex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : routexMint st amt val = none := by
  simp [routexMint, hLock]

theorem routex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * routexUnitCostWei) : routexMint st amt val = none := by
  unfold routexMint
  simp [Nat.not_le_of_lt hUnder]

theorem routex_zero_owner_rejected (st : ContractState) :
    routexAcceptOwner st 0 = none := by
  simp [routexAcceptOwner]
end LeanVerify
