import LeanVerify.Correctness
namespace LeanVerify
def routexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (routexMint routexInit 2 (2 * routexUnitCostWei)).isSome = true := by decide
example : routexMint { routexInit with locked := 2 } 1 routexUnitCostWei = none := by decide
example : routexAcceptOwner routexInit 0 = none := by decide
end LeanVerify
