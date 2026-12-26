import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows87 : Fast.Chunk cfg 87 1 :=
  Fast.Band.valid (r:=1) (k:=38) (s:=2) (by decide +kernel)
theorem rows88 : Fast.Chunk cfg 88 1 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)
theorem rows89 : Fast.Chunk cfg 89 1 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
