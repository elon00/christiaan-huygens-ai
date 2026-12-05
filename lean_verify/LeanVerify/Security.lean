import LeanVerify.Invariants
namespace LeanVerify
theorem christiaan_huygens_ai_curve_price_nonzero (supply : Nat) :
    christiaan_huygens_aiCurvePrice supply > 0 := by
  unfold christiaan_huygens_aiCurvePrice christiaan_huygens_aiInitialPrice
  omega

theorem christiaan_huygens_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : christiaan_huygens_aiDisburse st caller amt = none := by
  simp [christiaan_huygens_aiDisburse, hAuth]

theorem christiaan_huygens_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : christiaan_huygens_aiDisburse st caller amt = none := by
  unfold christiaan_huygens_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
