import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows323 : Fast.Chunk cfg 323 2 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=1) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 1 :=
  Fast.Band.valid (r:=2) (k:=98) (s:=1) (by decide +kernel)
theorem rows326 : Fast.Chunk cfg 326 2 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
