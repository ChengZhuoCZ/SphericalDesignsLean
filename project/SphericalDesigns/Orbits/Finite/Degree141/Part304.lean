import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows912 : Fast.Chunk cfg 912 1 :=
  Fast.Band.valid (r:=16) (k:=34) (s:=2) (by decide +kernel)
theorem rows913 : Fast.Chunk cfg 913 1 :=
  Fast.Band.valid (r:=16) (k:=36) (s:=2) (by decide +kernel)
theorem rows914 : Fast.Chunk cfg 914 1 :=
  Fast.Band.valid (r:=16) (k:=38) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
