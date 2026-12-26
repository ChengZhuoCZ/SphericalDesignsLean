import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows139 : Fast.Chunk cfg 139 7 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=2) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 7 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=2) (by decide +kernel)
theorem rows153 : Fast.Chunk cfg 153 6 :=
  Fast.Band.valid (r:=3) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091
