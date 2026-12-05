import LeanVerify.Invariants
namespace LeanVerify
theorem assetvault_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assetvault_gateMint st amt val = none := by
  simp [assetvault_gateMint, hLock]

theorem assetvault_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assetvault_gateUnitCostWei) : assetvault_gateMint st amt val = none := by
  unfold assetvault_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem assetvault_gate_zero_owner_rejected (st : ContractState) :
    assetvault_gateAcceptOwner st 0 = none := by
  simp [assetvault_gateAcceptOwner]
end LeanVerify
