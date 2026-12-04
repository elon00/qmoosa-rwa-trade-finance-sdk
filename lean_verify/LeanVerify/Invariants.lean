import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_rwa_trade_finance_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_rwa_trade_finance_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
