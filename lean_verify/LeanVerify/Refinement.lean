import LeanVerify.Correctness
namespace LeanVerify
def spacetime_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spacetime_lensMint spacetime_lensInit 2 (2 * spacetime_lensUnitCostWei)).isSome = true := by decide
example : spacetime_lensMint { spacetime_lensInit with locked := 2 } 1 spacetime_lensUnitCostWei = none := by decide
example : spacetime_lensAcceptOwner spacetime_lensInit 0 = none := by decide
end LeanVerify
