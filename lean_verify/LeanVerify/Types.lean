-- Grounded in bch-privacy-cashshuffle-ai (contracts/BCHPRIVProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_privacy_cashshuffle_aiUnitCostWei : Nat := 100000
def bch_privacy_cashshuffle_aiMaxCap : Nat := 10000
def bch_privacy_cashshuffle_aiDecimals : Nat := 9
inductive BchPrivacyCashshuffleAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
