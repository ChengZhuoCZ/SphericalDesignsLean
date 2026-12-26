import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows737 : Fast.Chunk cfg 737 2 :=
  Fast.Band.valid (r:=8) (k:=42) (s:=1) (by decide +kernel)
theorem rows739 : Fast.Chunk cfg 739 2 :=
  Fast.Band.valid (r:=8) (k:=44) (s:=1) (by decide +kernel)
theorem rows741 : Fast.Chunk cfg 741 2 :=
  Fast.Band.valid (r:=8) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
