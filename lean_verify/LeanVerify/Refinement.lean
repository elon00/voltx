import LeanVerify.Correctness
namespace LeanVerify
def voltxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voltxMint voltxInit 2 (2 * voltxUnitCostWei)).isSome = true := by decide
example : voltxMint { voltxInit with locked := 2 } 1 voltxUnitCostWei = none := by decide
example : voltxAcceptOwner voltxInit 0 = none := by decide
end LeanVerify
