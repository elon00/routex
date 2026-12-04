-- Grounded in routex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def routexUnitCostWei : Nat := 1
def routexMaxCap : Nat := 10000
def routexDecimals : Nat := 9
inductive RoutexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
