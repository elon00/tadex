import LeanVerify.Correctness
namespace LeanVerify
def tadexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tadexMint tadexInit 2 (2 * tadexUnitCostWei)).isSome = true := by decide
example : tadexMint { tadexInit with locked := 2 } 1 tadexUnitCostWei = none := by decide
example : tadexAcceptOwner tadexInit 0 = none := by decide
end LeanVerify
