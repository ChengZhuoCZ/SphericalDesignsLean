import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows765 : Fast.Chunk cfg 765 1 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=1) (by decide +kernel)
theorem rows766 : Fast.Chunk cfg 766 1 :=
  Fast.Band.valid (r:=8) (k:=7) (s:=1) (by decide +kernel)
theorem rows767 : Fast.Chunk cfg 767 1 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122
