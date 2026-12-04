import LeanVerify.Correctness
namespace LeanVerify
def circletInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (circletMint circletInit 2 (2 * circletUnitCostWei)).isSome = true := by decide
example : circletMint { circletInit with locked := 2 } 1 circletUnitCostWei = none := by decide
example : circletAcceptOwner circletInit 0 = none := by decide
end LeanVerify
