import LeanVerify.Correctness
namespace LeanVerify
def sheenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sheenMint sheenInit 2 (2 * sheenUnitCostWei)).isSome = true := by decide
example : sheenMint { sheenInit with locked := 2 } 1 sheenUnitCostWei = none := by decide
example : sheenAcceptOwner sheenInit 0 = none := by decide
end LeanVerify
