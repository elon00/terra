import LeanVerify.Invariants
namespace LeanVerify
theorem terra_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : terraMint st amt val = none := by
  simp [terraMint, hLock]

theorem terra_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * terraUnitCostWei) : terraMint st amt val = none := by
  unfold terraMint
  simp [Nat.not_le_of_lt hUnder]

theorem terra_zero_owner_rejected (st : ContractState) :
    terraAcceptOwner st 0 = none := by
  simp [terraAcceptOwner]
end LeanVerify
