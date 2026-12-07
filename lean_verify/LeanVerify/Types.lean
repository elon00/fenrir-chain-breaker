-- Grounded in fenrir-chain-breaker (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def fenrir_chain_breakerUnitCostWei : Nat := 100000
def fenrir_chain_breakerMaxCap : Nat := 10000
def fenrir_chain_breakerDecimals : Nat := 18
inductive FenrirChainBreakerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
