import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows144 : Fast.Chunk cfg 144 2 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=1) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 2 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=1) (by decide +kernel)
theorem rows148 : Fast.Chunk cfg 148 2 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
