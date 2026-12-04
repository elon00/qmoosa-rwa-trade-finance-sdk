import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_rwa_trade_finance_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_rwa_trade_finance_sdkMint st amt val = none := by
  simp [qmoosa_rwa_trade_finance_sdkMint, hLock]

theorem qmoosa_rwa_trade_finance_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_rwa_trade_finance_sdkUnitCostWei) : qmoosa_rwa_trade_finance_sdkMint st amt val = none := by
  unfold qmoosa_rwa_trade_finance_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_rwa_trade_finance_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_rwa_trade_finance_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_rwa_trade_finance_sdkAcceptOwner]
end LeanVerify
