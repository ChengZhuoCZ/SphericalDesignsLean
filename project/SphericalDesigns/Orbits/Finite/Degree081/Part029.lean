import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows409 : Fast.Chunk cfg 409 5 :=
  Fast.Band.valid (r:=15) (k:=10) (s:=2) (by decide +kernel)
theorem rows414 : Fast.Chunk cfg 414 1 :=
  Fast.Band.valid (r:=15) (k:=20) (s:=2) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 5 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081
