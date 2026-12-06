-- Grounded in klein-bottle-zero-leak (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def klein_bottle_zero_leakUnitCostWei : Nat := 100000
def klein_bottle_zero_leakMaxCap : Nat := 10000
def klein_bottle_zero_leakDecimals : Nat := 18
inductive KleinBottleZeroLeakErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
