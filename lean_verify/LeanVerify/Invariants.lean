import LeanVerify.Transitions
namespace LeanVerify
def routexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= routexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
