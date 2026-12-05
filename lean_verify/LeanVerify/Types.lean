-- Grounded in humanity-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def humanity_runUnitCostWei : Nat := 100000
def humanity_runMaxCap : Nat := 10000
def humanity_runDecimals : Nat := 18
inductive HumanityRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
