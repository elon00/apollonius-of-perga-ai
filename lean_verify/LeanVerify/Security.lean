import LeanVerify.Invariants
namespace LeanVerify
theorem apollonius_of_perga_ai_curve_price_nonzero (supply : Nat) :
    apollonius_of_perga_aiCurvePrice supply > 0 := by
  unfold apollonius_of_perga_aiCurvePrice apollonius_of_perga_aiInitialPrice
  omega

theorem apollonius_of_perga_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : apollonius_of_perga_aiDisburse st caller amt = none := by
  simp [apollonius_of_perga_aiDisburse, hAuth]

theorem apollonius_of_perga_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : apollonius_of_perga_aiDisburse st caller amt = none := by
  unfold apollonius_of_perga_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
