import LeanVerify.Correctness
namespace LeanVerify
def christiaan_huygens_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (christiaan_huygens_aiDisburse christiaan_huygens_aiInitReserve 7 200).isSome = true := by decide
example : christiaan_huygens_aiDisburse christiaan_huygens_aiInitReserve 9 200 = none := by decide
example : christiaan_huygens_aiDisburse christiaan_huygens_aiInitReserve 7 600 = none := by decide
end LeanVerify
