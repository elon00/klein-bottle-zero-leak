import LeanVerify.Invariants
namespace LeanVerify
theorem klein_bottle_zero_leak_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : klein_bottle_zero_leakMint st amt val = none := by
  simp [klein_bottle_zero_leakMint, hLock]

theorem klein_bottle_zero_leak_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * klein_bottle_zero_leakUnitCostWei) : klein_bottle_zero_leakMint st amt val = none := by
  unfold klein_bottle_zero_leakMint
  simp [Nat.not_le_of_lt hUnder]

theorem klein_bottle_zero_leak_zero_owner_rejected (st : ContractState) :
    klein_bottle_zero_leakAcceptOwner st 0 = none := by
  simp [klein_bottle_zero_leakAcceptOwner]
end LeanVerify
