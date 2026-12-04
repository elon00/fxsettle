import LeanVerify.Correctness
namespace LeanVerify
def fxsettleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fxsettleMint fxsettleInit 2 (2 * fxsettleUnitCostWei)).isSome = true := by decide
example : fxsettleMint { fxsettleInit with locked := 2 } 1 fxsettleUnitCostWei = none := by decide
example : fxsettleAcceptOwner fxsettleInit 0 = none := by decide
end LeanVerify
