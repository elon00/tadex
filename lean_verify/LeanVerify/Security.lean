import LeanVerify.Invariants
namespace LeanVerify
theorem tadex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tadexMint st amt val = none := by
  simp [tadexMint, hLock]

theorem tadex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tadexUnitCostWei) : tadexMint st amt val = none := by
  unfold tadexMint
  simp [Nat.not_le_of_lt hUnder]

theorem tadex_zero_owner_rejected (st : ContractState) :
    tadexAcceptOwner st 0 = none := by
  simp [tadexAcceptOwner]
end LeanVerify
