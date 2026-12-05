-- Grounded in jensen-huang-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def jensen_huang_aiUnitCostWei : Nat := 1
def jensen_huang_aiMaxCap : Nat := 10000
def jensen_huang_aiDecimals : Nat := 9
inductive JensenHuangAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
