import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1326 : Fast.Chunk cfg 1326 1 :=
  Fast.Band.valid (r:=13) (k:=40) (s:=1) (by decide +kernel)
theorem rows1327 : Fast.Chunk cfg 1327 1 :=
  Fast.Band.valid (r:=13) (k:=41) (s:=1) (by decide +kernel)
theorem rows1328 : Fast.Chunk cfg 1328 1 :=
  Fast.Band.valid (r:=13) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
