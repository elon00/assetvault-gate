import LeanVerify.Transitions
namespace LeanVerify
def assetvault_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assetvault_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
