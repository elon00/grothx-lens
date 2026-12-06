-- Grounded in grothx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def grothx_lensUnitCostWei : Nat := 100000
def grothx_lensMaxCap : Nat := 10000
def grothx_lensDecimals : Nat := 18
inductive GrothxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
