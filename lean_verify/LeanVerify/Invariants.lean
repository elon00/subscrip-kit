import LeanVerify.Transitions
namespace LeanVerify
def subscrip_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= subscrip_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
