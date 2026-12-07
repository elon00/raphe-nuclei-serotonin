import LeanVerify.Transitions
namespace LeanVerify
def raphe_nuclei_serotoninSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= raphe_nuclei_serotoninMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
