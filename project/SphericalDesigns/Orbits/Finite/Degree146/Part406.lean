import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1218 : Fast.Chunk cfg 1218 1 :=
  Fast.Band.valid (r:=11) (k:=42) (s:=1) (by decide +kernel)
theorem rows1219 : Fast.Chunk cfg 1219 1 :=
  Fast.Band.valid (r:=11) (k:=43) (s:=1) (by decide +kernel)
theorem rows1220 : Fast.Chunk cfg 1220 1 :=
  Fast.Band.valid (r:=11) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
