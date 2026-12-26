import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1233 : Fast.Chunk cfg 1233 1 :=
  Fast.Band.valid (r:=11) (k:=57) (s:=1) (by decide +kernel)
theorem rows1234 : Fast.Chunk cfg 1234 1 :=
  Fast.Band.valid (r:=11) (k:=58) (s:=1) (by decide +kernel)
theorem rows1235 : Fast.Chunk cfg 1235 1 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
