import LeanVerify.Security
namespace LeanVerify
theorem business_handbook_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : business_handbookMint st amt val = some st') :
    st'.totalSupply <= business_handbookMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold business_handbookMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem business_handbook_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : business_handbookMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold business_handbookMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
