import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows915 : Fast.Chunk cfg 915 1 :=
  Fast.Band.valid (r:=8) (k:=44) (s:=1) (by decide +kernel)
theorem rows916 : Fast.Chunk cfg 916 1 :=
  Fast.Band.valid (r:=8) (k:=45) (s:=1) (by decide +kernel)
theorem rows917 : Fast.Chunk cfg 917 1 :=
  Fast.Band.valid (r:=8) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136
