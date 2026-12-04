-- Grounded in fxsettle (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fxsettleUnitCostWei : Nat := 100000
def fxsettleMaxCap : Nat := 10000
def fxsettleDecimals : Nat := 18
inductive FxsettleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
