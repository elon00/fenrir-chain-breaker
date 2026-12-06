import LeanVerify.Security
namespace LeanVerify
theorem fenrir_chain_breaker_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : fenrir_chain_breakerMint st amt val = some st') :
    st'.totalSupply <= fenrir_chain_breakerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold fenrir_chain_breakerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem fenrir_chain_breaker_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : fenrir_chain_breakerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold fenrir_chain_breakerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
