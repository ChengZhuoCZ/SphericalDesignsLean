import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows42 : Fast.Chunk cfg 42 3 :=
  Fast.Band.valid (r:=0) (k:=86) (s:=2) (by decide +kernel)
theorem rows45 : Fast.Chunk cfg 45 7 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows52 : Fast.Chunk cfg 52 7 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091
