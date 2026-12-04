import LeanVerify.Correctness
namespace LeanVerify
def privilInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (privilMint privilInit 2 (2 * privilUnitCostWei)).isSome = true := by decide
example : privilMint { privilInit with locked := 2 } 1 privilUnitCostWei = none := by decide
example : privilAcceptOwner privilInit 0 = none := by decide
end LeanVerify
