import LeanVerify.Transitions
namespace LeanVerify
def hipparchus_aiCurvePrice (supply : Nat) : Nat :=
  hipparchus_aiInitialPrice + hipparchus_aiSlope * supply
end LeanVerify
