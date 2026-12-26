import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1275 : Fast.Chunk cfg 1275 1 :=
  Fast.Band.valid (r:=12) (k:=40) (s:=1) (by decide +kernel)
theorem rows1276 : Fast.Chunk cfg 1276 1 :=
  Fast.Band.valid (r:=12) (k:=41) (s:=1) (by decide +kernel)
theorem rows1277 : Fast.Chunk cfg 1277 1 :=
  Fast.Band.valid (r:=12) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
