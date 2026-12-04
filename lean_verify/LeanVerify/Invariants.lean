import LeanVerify.Transitions
namespace LeanVerify
def fermiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fermiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
