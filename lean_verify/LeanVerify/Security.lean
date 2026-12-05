import LeanVerify.Invariants
namespace LeanVerify
theorem diffpriv_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : diffpriv_gateMint st amt val = none := by
  simp [diffpriv_gateMint, hLock]

theorem diffpriv_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * diffpriv_gateUnitCostWei) : diffpriv_gateMint st amt val = none := by
  unfold diffpriv_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem diffpriv_gate_zero_owner_rejected (st : ContractState) :
    diffpriv_gateAcceptOwner st 0 = none := by
  simp [diffpriv_gateAcceptOwner]
end LeanVerify
