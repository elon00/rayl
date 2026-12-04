import LeanVerify.Correctness
namespace LeanVerify
def raylInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (raylMint raylInit 2 (2 * raylUnitCostWei)).isSome = true := by decide
example : raylMint { raylInit with locked := 2 } 1 raylUnitCostWei = none := by decide
example : raylAcceptOwner raylInit 0 = none := by decide
end LeanVerify
