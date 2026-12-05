import LeanVerify.Transitions
namespace LeanVerify
def lexicon_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lexicon_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
