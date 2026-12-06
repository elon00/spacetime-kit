import LeanVerify.Correctness
namespace LeanVerify
def spacetime_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spacetime_kitMint spacetime_kitInit 2 (2 * spacetime_kitUnitCostWei)).isSome = true := by decide
example : spacetime_kitMint { spacetime_kitInit with locked := 2 } 1 spacetime_kitUnitCostWei = none := by decide
example : spacetime_kitAcceptOwner spacetime_kitInit 0 = none := by decide
end LeanVerify
