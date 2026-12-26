import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1311 : Fast.Chunk cfg 1311 1 :=
  Fast.Band.valid (r:=13) (k:=25) (s:=1) (by decide +kernel)
theorem rows1312 : Fast.Chunk cfg 1312 1 :=
  Fast.Band.valid (r:=13) (k:=26) (s:=1) (by decide +kernel)
theorem rows1313 : Fast.Chunk cfg 1313 1 :=
  Fast.Band.valid (r:=13) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
