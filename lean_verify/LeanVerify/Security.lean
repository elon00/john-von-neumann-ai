import LeanVerify.Invariants
namespace LeanVerify
theorem john_von_neumann_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : john_von_neumann_aiMint st amt val = none := by
  simp [john_von_neumann_aiMint, hLock]

theorem john_von_neumann_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * john_von_neumann_aiUnitCostWei) : john_von_neumann_aiMint st amt val = none := by
  unfold john_von_neumann_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem john_von_neumann_ai_zero_owner_rejected (st : ContractState) :
    john_von_neumann_aiAcceptOwner st 0 = none := by
  simp [john_von_neumann_aiAcceptOwner]
end LeanVerify
