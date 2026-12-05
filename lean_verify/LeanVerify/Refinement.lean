import LeanVerify.Correctness
namespace LeanVerify
def bch_privacy_cashshuffle_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_privacy_cashshuffle_aiMint bch_privacy_cashshuffle_aiInit 2 (2 * bch_privacy_cashshuffle_aiUnitCostWei)).isSome = true := by decide
example : bch_privacy_cashshuffle_aiMint { bch_privacy_cashshuffle_aiInit with locked := 2 } 1 bch_privacy_cashshuffle_aiUnitCostWei = none := by decide
example : bch_privacy_cashshuffle_aiAcceptOwner bch_privacy_cashshuffle_aiInit 0 = none := by decide
end LeanVerify
