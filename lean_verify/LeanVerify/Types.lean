-- Grounded in fhegate-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fhegate_kitUnitCostWei : Nat := 100000
def fhegate_kitMaxCap : Nat := 10000
def fhegate_kitDecimals : Nat := 18
inductive FhegateKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
