-- Grounded in aladdin-blackrock-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def aladdin_blackrock_aiUnitCostWei : Nat := 1
def aladdin_blackrock_aiMaxCap : Nat := 10000
def aladdin_blackrock_aiDecimals : Nat := 9
inductive AladdinBlackrockAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
