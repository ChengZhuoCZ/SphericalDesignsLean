import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1248 : Fast.Chunk cfg 1248 1 :=
  Fast.Band.valid (r:=12) (k:=13) (s:=1) (by decide +kernel)
theorem rows1249 : Fast.Chunk cfg 1249 1 :=
  Fast.Band.valid (r:=12) (k:=14) (s:=1) (by decide +kernel)
theorem rows1250 : Fast.Chunk cfg 1250 1 :=
  Fast.Band.valid (r:=12) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
