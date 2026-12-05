-- Grounded in tadex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tadexUnitCostWei : Nat := 1
def tadexMaxCap : Nat := 10000
def tadexDecimals : Nat := 9
inductive TadexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
