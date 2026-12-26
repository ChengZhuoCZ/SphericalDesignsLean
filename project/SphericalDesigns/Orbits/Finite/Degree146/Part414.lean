import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1242 : Fast.Chunk cfg 1242 1 :=
  Fast.Band.valid (r:=12) (k:=7) (s:=1) (by decide +kernel)
theorem rows1243 : Fast.Chunk cfg 1243 1 :=
  Fast.Band.valid (r:=12) (k:=8) (s:=1) (by decide +kernel)
theorem rows1244 : Fast.Chunk cfg 1244 1 :=
  Fast.Band.valid (r:=12) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
