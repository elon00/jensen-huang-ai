import LeanVerify.Security
namespace LeanVerify
theorem jensen_huang_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : jensen_huang_aiMint st amt val = some st') :
    st'.totalSupply <= jensen_huang_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold jensen_huang_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem jensen_huang_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : jensen_huang_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold jensen_huang_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
