import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows504 : Fast.Chunk cfg 504 1 :=
  Fast.Band.valid (r:=4) (k:=45) (s:=1) (by decide +kernel)
theorem rows505 : Fast.Chunk cfg 505 1 :=
  Fast.Band.valid (r:=4) (k:=46) (s:=1) (by decide +kernel)
theorem rows506 : Fast.Chunk cfg 506 1 :=
  Fast.Band.valid (r:=4) (k:=47) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
