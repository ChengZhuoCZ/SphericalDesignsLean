import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows912 : Fast.Chunk cfg 912 1 :=
  Fast.Band.valid (r:=12) (k:=1) (s:=1) (by decide +kernel)
theorem rows913 : Fast.Chunk cfg 913 1 :=
  Fast.Band.valid (r:=12) (k:=2) (s:=1) (by decide +kernel)
theorem rows914 : Fast.Chunk cfg 914 1 :=
  Fast.Band.valid (r:=12) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
