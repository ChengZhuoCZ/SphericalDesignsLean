import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1299 : Fast.Chunk cfg 1299 1 :=
  Fast.Band.valid (r:=13) (k:=13) (s:=1) (by decide +kernel)
theorem rows1300 : Fast.Chunk cfg 1300 1 :=
  Fast.Band.valid (r:=13) (k:=14) (s:=1) (by decide +kernel)
theorem rows1301 : Fast.Chunk cfg 1301 1 :=
  Fast.Band.valid (r:=13) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
