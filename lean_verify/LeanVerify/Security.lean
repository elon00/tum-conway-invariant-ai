import LeanVerify.Invariants
namespace LeanVerify
theorem tum_conway_invariant_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_conway_invariant_aiMint st amt val = none := by
  simp [tum_conway_invariant_aiMint, hLock]

theorem tum_conway_invariant_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_conway_invariant_aiUnitCostWei) : tum_conway_invariant_aiMint st amt val = none := by
  unfold tum_conway_invariant_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_conway_invariant_ai_zero_owner_rejected (st : ContractState) :
    tum_conway_invariant_aiAcceptOwner st 0 = none := by
  simp [tum_conway_invariant_aiAcceptOwner]
end LeanVerify
