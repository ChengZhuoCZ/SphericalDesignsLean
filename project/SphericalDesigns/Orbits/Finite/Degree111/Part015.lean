import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows179 : Fast.Chunk cfg 179 4 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=2) (by decide +kernel)
theorem rows183 : Fast.Chunk cfg 183 4 :=
  Fast.Band.valid (r:=3) (k:=56) (s:=2) (by decide +kernel)
theorem rows187 : Fast.Chunk cfg 187 4 :=
  Fast.Band.valid (r:=3) (k:=64) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
