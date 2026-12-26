import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1209 : Fast.Chunk cfg 1209 1 :=
  Fast.Band.valid (r:=11) (k:=33) (s:=1) (by decide +kernel)
theorem rows1210 : Fast.Chunk cfg 1210 1 :=
  Fast.Band.valid (r:=11) (k:=34) (s:=1) (by decide +kernel)
theorem rows1211 : Fast.Chunk cfg 1211 1 :=
  Fast.Band.valid (r:=11) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
