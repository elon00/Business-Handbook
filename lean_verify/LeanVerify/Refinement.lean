import LeanVerify.Correctness
namespace LeanVerify
def business_handbookInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (business_handbookMint business_handbookInit 2 (2 * business_handbookUnitCostWei)).isSome = true := by decide
example : business_handbookMint { business_handbookInit with locked := 2 } 1 business_handbookUnitCostWei = none := by decide
example : business_handbookAcceptOwner business_handbookInit 0 = none := by decide
end LeanVerify
