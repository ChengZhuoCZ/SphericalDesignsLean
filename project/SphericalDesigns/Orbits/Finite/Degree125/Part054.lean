import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows322 : Fast.Chunk cfg 322 2 :=
  Fast.Band.valid (r:=5) (k:=76) (s:=2) (by decide +kernel)
theorem rows324 : Fast.Chunk cfg 324 2 :=
  Fast.Band.valid (r:=5) (k:=80) (s:=2) (by decide +kernel)
theorem rows326 : Fast.Chunk cfg 326 2 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
