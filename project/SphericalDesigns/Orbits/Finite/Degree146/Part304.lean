import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows912 : Fast.Chunk cfg 912 1 :=
  Fast.Band.valid (r:=7) (k:=52) (s:=1) (by decide +kernel)
theorem rows913 : Fast.Chunk cfg 913 1 :=
  Fast.Band.valid (r:=7) (k:=53) (s:=1) (by decide +kernel)
theorem rows914 : Fast.Chunk cfg 914 1 :=
  Fast.Band.valid (r:=7) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
