import LeanVerify.Invariants
namespace LeanVerify
theorem philippines_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : philippines_sovereign_aiExecute st n c sig = none := by
  simp [philippines_sovereign_aiExecute, hP]

theorem philippines_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    philippines_sovereign_aiExecute st n c false = none := by
  simp [philippines_sovereign_aiExecute]

theorem philippines_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : philippines_sovereign_aiExecute st n c sig = none := by
  unfold philippines_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
