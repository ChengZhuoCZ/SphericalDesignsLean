import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1176 : Fast.Chunk cfg 1176 1 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)
theorem rows1177 : Fast.Chunk cfg 1177 1 :=
  Fast.Band.valid (r:=11) (k:=1) (s:=1) (by decide +kernel)
theorem rows1178 : Fast.Chunk cfg 1178 1 :=
  Fast.Band.valid (r:=11) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
