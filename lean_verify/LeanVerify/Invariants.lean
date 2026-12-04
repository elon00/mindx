import LeanVerify.Transitions
namespace LeanVerify
def mindxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mindxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
