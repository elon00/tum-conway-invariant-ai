import LeanVerify.Correctness
namespace LeanVerify
def tum_conway_invariant_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_conway_invariant_aiMint tum_conway_invariant_aiInit 2 (2 * tum_conway_invariant_aiUnitCostWei)).isSome = true := by decide
example : tum_conway_invariant_aiMint { tum_conway_invariant_aiInit with locked := 2 } 1 tum_conway_invariant_aiUnitCostWei = none := by decide
example : tum_conway_invariant_aiAcceptOwner tum_conway_invariant_aiInit 0 = none := by decide
end LeanVerify
