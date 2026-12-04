import LeanVerify.Transitions
namespace LeanVerify
def fxsettleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fxsettleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
