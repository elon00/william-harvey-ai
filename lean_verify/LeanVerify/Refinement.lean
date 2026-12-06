import LeanVerify.Correctness
namespace LeanVerify
def william_harvey_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (william_harvey_aiDisburse william_harvey_aiInitReserve 7 200).isSome = true := by decide
example : william_harvey_aiDisburse william_harvey_aiInitReserve 9 200 = none := by decide
example : william_harvey_aiDisburse william_harvey_aiInitReserve 7 600 = none := by decide
end LeanVerify
