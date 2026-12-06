import LeanVerify.Security
namespace LeanVerify
theorem raphe_nuclei_serotonin_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : raphe_nuclei_serotoninMint st amt val = some st') :
    st'.totalSupply <= raphe_nuclei_serotoninMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold raphe_nuclei_serotoninMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem raphe_nuclei_serotonin_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : raphe_nuclei_serotoninMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold raphe_nuclei_serotoninMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
