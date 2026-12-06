import LeanVerify.Correctness
namespace LeanVerify
def grothx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (grothx_lensMint grothx_lensInit 2 (2 * grothx_lensUnitCostWei)).isSome = true := by decide
example : grothx_lensMint { grothx_lensInit with locked := 2 } 1 grothx_lensUnitCostWei = none := by decide
example : grothx_lensAcceptOwner grothx_lensInit 0 = none := by decide
end LeanVerify
