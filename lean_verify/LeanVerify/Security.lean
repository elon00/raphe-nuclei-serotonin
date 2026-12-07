import LeanVerify.Invariants
namespace LeanVerify
theorem raphe_nuclei_serotonin_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : raphe_nuclei_serotoninMint st amt val = none := by
  simp [raphe_nuclei_serotoninMint, hLock]

theorem raphe_nuclei_serotonin_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * raphe_nuclei_serotoninUnitCostWei) : raphe_nuclei_serotoninMint st amt val = none := by
  unfold raphe_nuclei_serotoninMint
  simp [Nat.not_le_of_lt hUnder]

theorem raphe_nuclei_serotonin_zero_owner_rejected (st : ContractState) :
    raphe_nuclei_serotoninAcceptOwner st 0 = none := by
  simp [raphe_nuclei_serotoninAcceptOwner]
end LeanVerify
