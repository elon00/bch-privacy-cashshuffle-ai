import LeanVerify.Invariants
namespace LeanVerify
theorem bch_privacy_cashshuffle_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_privacy_cashshuffle_aiMint st amt val = none := by
  simp [bch_privacy_cashshuffle_aiMint, hLock]

theorem bch_privacy_cashshuffle_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_privacy_cashshuffle_aiUnitCostWei) : bch_privacy_cashshuffle_aiMint st amt val = none := by
  unfold bch_privacy_cashshuffle_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_privacy_cashshuffle_ai_zero_owner_rejected (st : ContractState) :
    bch_privacy_cashshuffle_aiAcceptOwner st 0 = none := by
  simp [bch_privacy_cashshuffle_aiAcceptOwner]
end LeanVerify
