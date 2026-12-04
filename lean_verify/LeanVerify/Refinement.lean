import LeanVerify.Correctness
namespace LeanVerify
def fermiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fermiMint fermiInit 2 (2 * fermiUnitCostWei)).isSome = true := by decide
example : fermiMint { fermiInit with locked := 2 } 1 fermiUnitCostWei = none := by decide
example : fermiAcceptOwner fermiInit 0 = none := by decide
end LeanVerify
