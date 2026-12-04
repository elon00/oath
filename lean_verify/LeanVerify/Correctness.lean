import LeanVerify.Security
namespace LeanVerify
theorem oath_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : oathMint st amt val = some st') :
    st'.totalSupply <= oathMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold oathMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem oath_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : oathMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold oathMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
