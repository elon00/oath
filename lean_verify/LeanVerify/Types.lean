-- Grounded in oath (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def oathUnitCostWei : Nat := 1
def oathMaxCap : Nat := 10000
def oathDecimals : Nat := 9
inductive OathErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
