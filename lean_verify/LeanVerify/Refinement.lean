import LeanVerify.Correctness
namespace LeanVerify
def oathInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (oathMint oathInit 2 (2 * oathUnitCostWei)).isSome = true := by decide
example : oathMint { oathInit with locked := 2 } 1 oathUnitCostWei = none := by decide
example : oathAcceptOwner oathInit 0 = none := by decide
end LeanVerify
