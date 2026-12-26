import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows324 : Fast.Chunk cfg 324 1 :=
  Fast.Band.valid (r:=5) (k:=80) (s:=2) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 1 :=
  Fast.Band.valid (r:=5) (k:=82) (s:=2) (by decide +kernel)
theorem rows326 : Fast.Chunk cfg 326 1 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
