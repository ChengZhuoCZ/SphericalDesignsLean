import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows482 : Fast.Chunk cfg 482 2 :=
  Fast.Band.valid (r:=5) (k:=38) (s:=1) (by decide +kernel)
theorem rows484 : Fast.Chunk cfg 484 2 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=1) (by decide +kernel)
theorem rows486 : Fast.Chunk cfg 486 2 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
