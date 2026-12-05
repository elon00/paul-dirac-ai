-- Grounded in paul-dirac-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def paul_dirac_aiUnitCostWei : Nat := 1
def paul_dirac_aiMaxCap : Nat := 10000
def paul_dirac_aiDecimals : Nat := 9
inductive PaulDiracAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
