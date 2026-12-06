import LeanVerify.Transitions
namespace LeanVerify
def william_harvey_aiCurvePrice (supply : Nat) : Nat :=
  william_harvey_aiInitialPrice + william_harvey_aiSlope * supply
end LeanVerify
