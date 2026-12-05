-- Grounded in terra (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def terraUnitCostWei : Nat := 100000
def terraMaxCap : Nat := 10000
def terraDecimals : Nat := 18
inductive TerraErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
