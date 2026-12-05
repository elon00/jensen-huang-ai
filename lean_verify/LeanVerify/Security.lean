import LeanVerify.Invariants
namespace LeanVerify
theorem jensen_huang_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : jensen_huang_aiMint st amt val = none := by
  simp [jensen_huang_aiMint, hLock]

theorem jensen_huang_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * jensen_huang_aiUnitCostWei) : jensen_huang_aiMint st amt val = none := by
  unfold jensen_huang_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem jensen_huang_ai_zero_owner_rejected (st : ContractState) :
    jensen_huang_aiAcceptOwner st 0 = none := by
  simp [jensen_huang_aiAcceptOwner]
end LeanVerify
