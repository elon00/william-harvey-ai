import LeanVerify.Invariants
namespace LeanVerify
theorem william_harvey_ai_curve_price_nonzero (supply : Nat) :
    william_harvey_aiCurvePrice supply > 0 := by
  unfold william_harvey_aiCurvePrice william_harvey_aiInitialPrice
  omega

theorem william_harvey_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : william_harvey_aiDisburse st caller amt = none := by
  simp [william_harvey_aiDisburse, hAuth]

theorem william_harvey_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : william_harvey_aiDisburse st caller amt = none := by
  unfold william_harvey_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
