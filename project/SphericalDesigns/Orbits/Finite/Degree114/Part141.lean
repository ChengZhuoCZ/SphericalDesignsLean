import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows836 : Fast.Chunk cfg 836 2 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=1) (by decide +kernel)
theorem rows838 : Fast.Chunk cfg 838 2 :=
  Fast.Band.valid (r:=11) (k:=14) (s:=1) (by decide +kernel)
theorem rows840 : Fast.Chunk cfg 840 2 :=
  Fast.Band.valid (r:=11) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
