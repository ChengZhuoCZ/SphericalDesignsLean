import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows101 : Fast.Chunk cfg 101 7 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=2) (by decide +kernel)
theorem rows108 : Fast.Chunk cfg 108 7 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=2) (by decide +kernel)
theorem rows115 : Fast.Chunk cfg 115 7 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091
