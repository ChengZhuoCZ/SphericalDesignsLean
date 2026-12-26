import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows150 : Fast.Chunk cfg 150 2 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=1) (by decide +kernel)
theorem rows152 : Fast.Chunk cfg 152 2 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=1) (by decide +kernel)
theorem rows154 : Fast.Chunk cfg 154 2 :=
  Fast.Band.valid (r:=1) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
