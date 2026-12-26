import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows804 : Fast.Chunk cfg 804 1 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=1) (by decide +kernel)
theorem rows805 : Fast.Chunk cfg 805 1 :=
  Fast.Band.valid (r:=9) (k:=41) (s:=1) (by decide +kernel)
theorem rows806 : Fast.Chunk cfg 806 1 :=
  Fast.Band.valid (r:=9) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116
