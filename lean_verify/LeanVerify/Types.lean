-- Grounded in tum-conway-invariant-ai (contracts/TUMCWYProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def tum_conway_invariant_aiUnitCostWei : Nat := 100000
def tum_conway_invariant_aiMaxCap : Nat := 10000
def tum_conway_invariant_aiDecimals : Nat := 9
inductive TumConwayInvariantAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
