-- Grounded in john-von-neumann-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def john_von_neumann_aiUnitCostWei : Nat := 1
def john_von_neumann_aiMaxCap : Nat := 10000
def john_von_neumann_aiDecimals : Nat := 9
inductive JohnVonNeumannAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
