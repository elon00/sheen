-- Grounded in sheen (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sheenUnitCostWei : Nat := 1
def sheenMaxCap : Nat := 10000
def sheenDecimals : Nat := 9
inductive SheenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
