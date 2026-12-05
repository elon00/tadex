import LeanVerify.Security
namespace LeanVerify
theorem tadex_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tadexMint st amt val = some st') :
    st'.totalSupply <= tadexMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tadexMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tadex_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tadexMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tadexMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
