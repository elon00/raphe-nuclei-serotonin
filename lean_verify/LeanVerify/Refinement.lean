import LeanVerify.Correctness
namespace LeanVerify
def raphe_nuclei_serotoninInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (raphe_nuclei_serotoninMint raphe_nuclei_serotoninInit 2 (2 * raphe_nuclei_serotoninUnitCostWei)).isSome = true := by decide
example : raphe_nuclei_serotoninMint { raphe_nuclei_serotoninInit with locked := 2 } 1 raphe_nuclei_serotoninUnitCostWei = none := by decide
example : raphe_nuclei_serotoninAcceptOwner raphe_nuclei_serotoninInit 0 = none := by decide
end LeanVerify
