import LeanVerify.Correctness
namespace LeanVerify
def zkbridge_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkbridge_runMint zkbridge_runInit 2 (2 * zkbridge_runUnitCostWei)).isSome = true := by decide
example : zkbridge_runMint { zkbridge_runInit with locked := 2 } 1 zkbridge_runUnitCostWei = none := by decide
example : zkbridge_runAcceptOwner zkbridge_runInit 0 = none := by decide
end LeanVerify
