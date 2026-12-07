-- Grounded in raphe-nuclei-serotonin (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def raphe_nuclei_serotoninUnitCostWei : Nat := 100000
def raphe_nuclei_serotoninMaxCap : Nat := 10000
def raphe_nuclei_serotoninDecimals : Nat := 18
inductive RapheNucleiSerotoninErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
