import LeanVerify.Transitions
namespace LeanVerify
def blockchain_for_financial_transectionsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blockchain_for_financial_transectionsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
