import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1236 : Fast.Chunk cfg 1236 1 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=1) (by decide +kernel)
theorem rows1237 : Fast.Chunk cfg 1237 1 :=
  Fast.Band.valid (r:=13) (k:=3) (s:=1) (by decide +kernel)
theorem rows1238 : Fast.Chunk cfg 1238 1 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142
