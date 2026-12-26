import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows180 : Fast.Chunk cfg 180 7 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=2) (by decide +kernel)
theorem rows187 : Fast.Chunk cfg 187 2 :=
  Fast.Band.valid (r:=4) (k:=56) (s:=2) (by decide +kernel)
theorem rows189 : Fast.Chunk cfg 189 7 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091
