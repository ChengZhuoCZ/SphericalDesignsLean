import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows624 : Fast.Chunk cfg 624 2 :=
  Fast.Band.valid (r:=7) (k:=2) (s:=1) (by decide +kernel)
theorem rows626 : Fast.Chunk cfg 626 2 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=1) (by decide +kernel)
theorem rows628 : Fast.Chunk cfg 628 2 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
