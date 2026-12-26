import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 2 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=1) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 1 :=
  Fast.Band.valid (r:=1) (k:=98) (s:=1) (by decide +kernel)
theorem rows207 : Fast.Chunk cfg 207 2 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
