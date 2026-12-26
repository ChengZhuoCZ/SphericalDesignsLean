import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows320 : Fast.Chunk cfg 320 3 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=1) (by decide +kernel)
theorem rows323 : Fast.Chunk cfg 323 3 :=
  Fast.Band.valid (r:=3) (k:=51) (s:=1) (by decide +kernel)
theorem rows326 : Fast.Chunk cfg 326 3 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
