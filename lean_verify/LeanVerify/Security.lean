import LeanVerify.Invariants
namespace LeanVerify
theorem paul_dirac_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : paul_dirac_aiMint st amt val = none := by
  simp [paul_dirac_aiMint, hLock]

theorem paul_dirac_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * paul_dirac_aiUnitCostWei) : paul_dirac_aiMint st amt val = none := by
  unfold paul_dirac_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem paul_dirac_ai_zero_owner_rejected (st : ContractState) :
    paul_dirac_aiAcceptOwner st 0 = none := by
  simp [paul_dirac_aiAcceptOwner]
end LeanVerify
