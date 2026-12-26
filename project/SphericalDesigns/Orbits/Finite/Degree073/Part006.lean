import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows118 : Fast.Chunk cfg 118 7 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=2) (by decide +kernel)
theorem rows125 : Fast.Chunk cfg 125 7 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=2) (by decide +kernel)
theorem rows132 : Fast.Chunk cfg 132 3 :=
  Fast.Band.valid (r:=3) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073
