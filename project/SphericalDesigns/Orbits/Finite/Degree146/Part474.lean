import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1422 : Fast.Chunk cfg 1422 1 :=
  Fast.Band.valid (r:=18) (k:=1) (s:=1) (by decide +kernel)
theorem rows1423 : Fast.Chunk cfg 1423 1 :=
  Fast.Band.valid (r:=18) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
