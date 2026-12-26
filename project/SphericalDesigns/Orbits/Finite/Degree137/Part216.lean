import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows648 : Fast.Chunk cfg 648 1 :=
  Fast.Band.valid (r:=12) (k:=38) (s:=2) (by decide +kernel)
theorem rows649 : Fast.Chunk cfg 649 1 :=
  Fast.Band.valid (r:=12) (k:=40) (s:=2) (by decide +kernel)
theorem rows650 : Fast.Chunk cfg 650 1 :=
  Fast.Band.valid (r:=12) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
