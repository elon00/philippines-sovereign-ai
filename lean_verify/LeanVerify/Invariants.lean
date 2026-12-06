import LeanVerify.Transitions
namespace LeanVerify
def philippines_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= philippines_sovereign_aiQuotaCap
end LeanVerify
