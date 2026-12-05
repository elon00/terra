import LeanVerify.Correctness
namespace LeanVerify
def terraInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (terraMint terraInit 2 (2 * terraUnitCostWei)).isSome = true := by decide
example : terraMint { terraInit with locked := 2 } 1 terraUnitCostWei = none := by decide
example : terraAcceptOwner terraInit 0 = none := by decide
end LeanVerify
