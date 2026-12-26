import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows624 : Fast.Chunk cfg 624 1 :=
  Fast.Band.valid (r:=5) (k:=30) (s:=1) (by decide +kernel)
theorem rows625 : Fast.Chunk cfg 625 1 :=
  Fast.Band.valid (r:=5) (k:=31) (s:=1) (by decide +kernel)
theorem rows626 : Fast.Chunk cfg 626 1 :=
  Fast.Band.valid (r:=5) (k:=32) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
