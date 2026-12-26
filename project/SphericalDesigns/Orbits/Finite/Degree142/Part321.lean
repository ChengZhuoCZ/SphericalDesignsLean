import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows963 : Fast.Chunk cfg 963 1 :=
  Fast.Band.valid (r:=8) (k:=44) (s:=1) (by decide +kernel)
theorem rows964 : Fast.Chunk cfg 964 1 :=
  Fast.Band.valid (r:=8) (k:=45) (s:=1) (by decide +kernel)
theorem rows965 : Fast.Chunk cfg 965 1 :=
  Fast.Band.valid (r:=8) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
