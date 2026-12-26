import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1221 : Fast.Chunk cfg 1221 1 :=
  Fast.Band.valid (r:=11) (k:=45) (s:=1) (by decide +kernel)
theorem rows1222 : Fast.Chunk cfg 1222 1 :=
  Fast.Band.valid (r:=11) (k:=46) (s:=1) (by decide +kernel)
theorem rows1223 : Fast.Chunk cfg 1223 1 :=
  Fast.Band.valid (r:=11) (k:=47) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
