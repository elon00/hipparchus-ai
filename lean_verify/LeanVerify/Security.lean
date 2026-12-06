import LeanVerify.Invariants
namespace LeanVerify
theorem hipparchus_ai_curve_price_nonzero (supply : Nat) :
    hipparchus_aiCurvePrice supply > 0 := by
  unfold hipparchus_aiCurvePrice hipparchus_aiInitialPrice
  omega

theorem hipparchus_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : hipparchus_aiDisburse st caller amt = none := by
  simp [hipparchus_aiDisburse, hAuth]

theorem hipparchus_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : hipparchus_aiDisburse st caller amt = none := by
  unfold hipparchus_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
