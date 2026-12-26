import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1188 : Fast.Chunk cfg 1188 1 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=1) (by decide +kernel)
theorem rows1189 : Fast.Chunk cfg 1189 1 :=
  Fast.Band.valid (r:=11) (k:=13) (s:=1) (by decide +kernel)
theorem rows1190 : Fast.Chunk cfg 1190 1 :=
  Fast.Band.valid (r:=11) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
