import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows153 : Fast.Chunk cfg 153 1 :=
  Fast.Band.valid (r:=2) (k:=38) (s:=2) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 1 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)
theorem rows155 : Fast.Chunk cfg 155 1 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
