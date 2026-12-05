import LeanVerify.Invariants
namespace LeanVerify
theorem aladdin_blackrock_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aladdin_blackrock_aiMint st amt val = none := by
  simp [aladdin_blackrock_aiMint, hLock]

theorem aladdin_blackrock_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aladdin_blackrock_aiUnitCostWei) : aladdin_blackrock_aiMint st amt val = none := by
  unfold aladdin_blackrock_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem aladdin_blackrock_ai_zero_owner_rejected (st : ContractState) :
    aladdin_blackrock_aiAcceptOwner st 0 = none := by
  simp [aladdin_blackrock_aiAcceptOwner]
end LeanVerify
