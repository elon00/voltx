-- Grounded in voltx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voltxUnitCostWei : Nat := 1
def voltxMaxCap : Nat := 10000
def voltxDecimals : Nat := 9
inductive VoltxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
