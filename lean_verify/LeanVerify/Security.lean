import LeanVerify.Invariants
namespace LeanVerify
theorem sheen_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sheenMint st amt val = none := by
  simp [sheenMint, hLock]

theorem sheen_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sheenUnitCostWei) : sheenMint st amt val = none := by
  unfold sheenMint
  simp [Nat.not_le_of_lt hUnder]

theorem sheen_zero_owner_rejected (st : ContractState) :
    sheenAcceptOwner st 0 = none := by
  simp [sheenAcceptOwner]
end LeanVerify
