import LeanVerify.Correctness
namespace LeanVerify
def humanity_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (humanity_runMint humanity_runInit 2 (2 * humanity_runUnitCostWei)).isSome = true := by decide
example : humanity_runMint { humanity_runInit with locked := 2 } 1 humanity_runUnitCostWei = none := by decide
example : humanity_runAcceptOwner humanity_runInit 0 = none := by decide
end LeanVerify
