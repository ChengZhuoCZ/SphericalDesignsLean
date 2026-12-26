import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows678 : Fast.Chunk cfg 678 2 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=1) (by decide +kernel)
theorem rows680 : Fast.Chunk cfg 680 2 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=1) (by decide +kernel)
theorem rows682 : Fast.Chunk cfg 682 2 :=
  Fast.Band.valid (r:=7) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
