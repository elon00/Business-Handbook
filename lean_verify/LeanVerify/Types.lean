-- Grounded in Business-Handbook (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def business_handbookUnitCostWei : Nat := 100000
def business_handbookMaxCap : Nat := 10000
def business_handbookDecimals : Nat := 18
inductive BusinessHandbookErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
