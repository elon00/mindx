import LeanVerify.Correctness
namespace LeanVerify
def mindxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mindxMint mindxInit 2 (2 * mindxUnitCostWei)).isSome = true := by decide
example : mindxMint { mindxInit with locked := 2 } 1 mindxUnitCostWei = none := by decide
example : mindxAcceptOwner mindxInit 0 = none := by decide
end LeanVerify
