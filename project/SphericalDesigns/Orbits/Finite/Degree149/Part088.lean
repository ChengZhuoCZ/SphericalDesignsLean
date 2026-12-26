import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows524 : Fast.Chunk cfg 524 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)
theorem rows526 : Fast.Chunk cfg 526 2 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=2) (by decide +kernel)
theorem rows528 : Fast.Chunk cfg 528 2 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
