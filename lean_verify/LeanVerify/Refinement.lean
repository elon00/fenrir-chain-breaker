import LeanVerify.Correctness
namespace LeanVerify
def fenrir_chain_breakerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fenrir_chain_breakerMint fenrir_chain_breakerInit 2 (2 * fenrir_chain_breakerUnitCostWei)).isSome = true := by decide
example : fenrir_chain_breakerMint { fenrir_chain_breakerInit with locked := 2 } 1 fenrir_chain_breakerUnitCostWei = none := by decide
example : fenrir_chain_breakerAcceptOwner fenrir_chain_breakerInit 0 = none := by decide
end LeanVerify
