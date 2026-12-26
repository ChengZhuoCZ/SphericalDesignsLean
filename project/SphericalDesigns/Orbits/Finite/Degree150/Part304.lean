import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows912 : Fast.Chunk cfg 912 1 :=
  Fast.Band.valid (r:=7) (k:=66) (s:=1) (by decide +kernel)
theorem rows913 : Fast.Chunk cfg 913 1 :=
  Fast.Band.valid (r:=7) (k:=67) (s:=1) (by decide +kernel)
theorem rows914 : Fast.Chunk cfg 914 1 :=
  Fast.Band.valid (r:=7) (k:=68) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
