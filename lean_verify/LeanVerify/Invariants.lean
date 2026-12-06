import LeanVerify.Transitions
namespace LeanVerify
def apollonius_of_perga_aiCurvePrice (supply : Nat) : Nat :=
  apollonius_of_perga_aiInitialPrice + apollonius_of_perga_aiSlope * supply
end LeanVerify
