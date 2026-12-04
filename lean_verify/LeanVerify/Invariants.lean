import LeanVerify.Transitions
namespace LeanVerify
def business_handbookSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= business_handbookMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
