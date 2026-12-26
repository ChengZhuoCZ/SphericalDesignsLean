import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows323 : Fast.Chunk cfg 323 1 :=
  Fast.Band.valid (r:=4) (k:=108) (s:=2) (by decide +kernel)
theorem rows324 : Fast.Chunk cfg 324 2 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows326 : Fast.Chunk cfg 326 2 :=
  Fast.Band.valid (r:=5) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
