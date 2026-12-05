import LeanVerify.Transitions
namespace LeanVerify
def bch_privacy_cashshuffle_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_privacy_cashshuffle_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
