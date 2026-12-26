import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows101 : Fast.Chunk cfg 101 7 :=
  Fast.Band.valid (r:=1) (k:=21) (s:=1) (by decide +kernel)
theorem rows108 : Fast.Chunk cfg 108 7 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=1) (by decide +kernel)
theorem rows115 : Fast.Chunk cfg 115 7 :=
  Fast.Band.valid (r:=1) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080
