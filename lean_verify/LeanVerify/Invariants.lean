import LeanVerify.Transitions
namespace LeanVerify
def cryptopkg_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cryptopkg_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
