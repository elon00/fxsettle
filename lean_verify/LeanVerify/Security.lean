import LeanVerify.Invariants
namespace LeanVerify
theorem fxsettle_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fxsettleMint st amt val = none := by
  simp [fxsettleMint, hLock]

theorem fxsettle_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fxsettleUnitCostWei) : fxsettleMint st amt val = none := by
  unfold fxsettleMint
  simp [Nat.not_le_of_lt hUnder]

theorem fxsettle_zero_owner_rejected (st : ContractState) :
    fxsettleAcceptOwner st 0 = none := by
  simp [fxsettleAcceptOwner]
end LeanVerify
