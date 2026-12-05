import LeanVerify.Correctness
namespace LeanVerify
def assetvault_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assetvault_gateMint assetvault_gateInit 2 (2 * assetvault_gateUnitCostWei)).isSome = true := by decide
example : assetvault_gateMint { assetvault_gateInit with locked := 2 } 1 assetvault_gateUnitCostWei = none := by decide
example : assetvault_gateAcceptOwner assetvault_gateInit 0 = none := by decide
end LeanVerify
