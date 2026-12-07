import LeanVerify.Invariants
namespace LeanVerify
theorem fenrir_chain_breaker_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fenrir_chain_breakerMint st amt val = none := by
  simp [fenrir_chain_breakerMint, hLock]

theorem fenrir_chain_breaker_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fenrir_chain_breakerUnitCostWei) : fenrir_chain_breakerMint st amt val = none := by
  unfold fenrir_chain_breakerMint
  simp [Nat.not_le_of_lt hUnder]

theorem fenrir_chain_breaker_zero_owner_rejected (st : ContractState) :
    fenrir_chain_breakerAcceptOwner st 0 = none := by
  simp [fenrir_chain_breakerAcceptOwner]
end LeanVerify
