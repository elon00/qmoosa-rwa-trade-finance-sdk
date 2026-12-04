-- Grounded in qmoosa-rwa-trade-finance-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_rwa_trade_finance_sdkUnitCostWei : Nat := 100000
def qmoosa_rwa_trade_finance_sdkMaxCap : Nat := 10000
def qmoosa_rwa_trade_finance_sdkDecimals : Nat := 18
inductive QmoosaRwaTradeFinanceSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
