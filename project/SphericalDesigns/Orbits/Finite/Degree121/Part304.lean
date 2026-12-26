import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows912 : Fast.Chunk cfg 912 1 :=
  Fast.Band.valid (r:=24) (k:=2) (s:=2) (by decide +kernel)
theorem rows913 : Fast.Chunk cfg 913 1 :=
  Fast.Band.valid (r:=24) (k:=4) (s:=2) (by decide +kernel)
theorem rows914 : Fast.Chunk cfg 914 1 :=
  Fast.Band.valid (r:=24) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
