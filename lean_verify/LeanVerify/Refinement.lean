import LeanVerify.Correctness
namespace LeanVerify
def klein_bottle_zero_leakInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (klein_bottle_zero_leakMint klein_bottle_zero_leakInit 2 (2 * klein_bottle_zero_leakUnitCostWei)).isSome = true := by decide
example : klein_bottle_zero_leakMint { klein_bottle_zero_leakInit with locked := 2 } 1 klein_bottle_zero_leakUnitCostWei = none := by decide
example : klein_bottle_zero_leakAcceptOwner klein_bottle_zero_leakInit 0 = none := by decide
end LeanVerify
