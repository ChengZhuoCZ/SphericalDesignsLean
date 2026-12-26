import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows669 : Fast.Chunk cfg 669 1 :=
  Fast.Band.valid (r:=10) (k:=100) (s:=2) (by decide +kernel)
theorem rows670 : Fast.Chunk cfg 670 1 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows671 : Fast.Chunk cfg 671 1 :=
  Fast.Band.valid (r:=11) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
