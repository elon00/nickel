import LeanVerify.Correctness
namespace LeanVerify
def nickelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nickelMint nickelInit 2 (2 * nickelUnitCostWei)).isSome = true := by decide
example : nickelMint { nickelInit with locked := 2 } 1 nickelUnitCostWei = none := by decide
example : nickelAcceptOwner nickelInit 0 = none := by decide
end LeanVerify
