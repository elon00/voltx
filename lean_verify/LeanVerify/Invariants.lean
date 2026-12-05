import LeanVerify.Transitions
namespace LeanVerify
def voltxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voltxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
