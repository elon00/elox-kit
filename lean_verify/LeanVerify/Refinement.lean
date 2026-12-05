import LeanVerify.Correctness
namespace LeanVerify
def elox_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elox_kitMint elox_kitInit 2 (2 * elox_kitUnitCostWei)).isSome = true := by decide
example : elox_kitMint { elox_kitInit with locked := 2 } 1 elox_kitUnitCostWei = none := by decide
example : elox_kitAcceptOwner elox_kitInit 0 = none := by decide
end LeanVerify
