import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows330 : Fast.Chunk cfg 330 1 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)
theorem rows331 : Fast.Chunk cfg 331 1 :=
  Fast.Band.valid (r:=2) (k:=46) (s:=1) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 1 :=
  Fast.Band.valid (r:=2) (k:=47) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
