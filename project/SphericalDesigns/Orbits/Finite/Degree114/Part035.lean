import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows210 : Fast.Chunk cfg 210 2 :=
  Fast.Band.valid (r:=1) (k:=96) (s:=1) (by decide +kernel)
theorem rows212 : Fast.Chunk cfg 212 2 :=
  Fast.Band.valid (r:=1) (k:=98) (s:=1) (by decide +kernel)
theorem rows214 : Fast.Chunk cfg 214 2 :=
  Fast.Band.valid (r:=1) (k:=100) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
