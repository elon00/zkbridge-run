-- Grounded in zkbridge-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkbridge_runUnitCostWei : Nat := 100000
def zkbridge_runMaxCap : Nat := 10000
def zkbridge_runDecimals : Nat := 18
inductive ZkbridgeRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
