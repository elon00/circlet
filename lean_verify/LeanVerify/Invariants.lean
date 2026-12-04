import LeanVerify.Transitions
namespace LeanVerify
def circletSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= circletMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
