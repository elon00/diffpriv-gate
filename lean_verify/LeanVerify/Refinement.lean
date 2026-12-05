import LeanVerify.Correctness
namespace LeanVerify
def diffpriv_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (diffpriv_gateMint diffpriv_gateInit 2 (2 * diffpriv_gateUnitCostWei)).isSome = true := by decide
example : diffpriv_gateMint { diffpriv_gateInit with locked := 2 } 1 diffpriv_gateUnitCostWei = none := by decide
example : diffpriv_gateAcceptOwner diffpriv_gateInit 0 = none := by decide
end LeanVerify
