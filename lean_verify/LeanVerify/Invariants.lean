import LeanVerify.Transitions
namespace LeanVerify
def christiaan_huygens_aiCurvePrice (supply : Nat) : Nat :=
  christiaan_huygens_aiInitialPrice + christiaan_huygens_aiSlope * supply
end LeanVerify
