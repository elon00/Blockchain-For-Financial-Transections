import LeanVerify.Security
namespace LeanVerify
theorem blockchain_for_financial_transections_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : blockchain_for_financial_transectionsMint st amt val = some st') :
    st'.totalSupply <= blockchain_for_financial_transectionsMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold blockchain_for_financial_transectionsMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem blockchain_for_financial_transections_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : blockchain_for_financial_transectionsMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold blockchain_for_financial_transectionsMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
