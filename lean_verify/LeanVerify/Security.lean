import LeanVerify.Invariants
namespace LeanVerify
theorem joseph_priestley_ai_curve_price_nonzero (supply : Nat) :
    joseph_priestley_aiCurvePrice supply > 0 := by
  unfold joseph_priestley_aiCurvePrice joseph_priestley_aiInitialPrice
  omega

theorem joseph_priestley_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : joseph_priestley_aiDisburse st caller amt = none := by
  simp [joseph_priestley_aiDisburse, hAuth]

theorem joseph_priestley_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : joseph_priestley_aiDisburse st caller amt = none := by
  unfold joseph_priestley_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
