import LeanVerify.Security
namespace LeanVerify
theorem klein_bottle_zero_leak_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : klein_bottle_zero_leakMint st amt val = some st') :
    st'.totalSupply <= klein_bottle_zero_leakMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold klein_bottle_zero_leakMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem klein_bottle_zero_leak_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : klein_bottle_zero_leakMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold klein_bottle_zero_leakMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
