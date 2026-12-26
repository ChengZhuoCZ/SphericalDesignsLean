import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows646 : Fast.Chunk cfg 646 2 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=1) (by decide +kernel)
theorem rows648 : Fast.Chunk cfg 648 2 :=
  Fast.Band.valid (r:=9) (k:=10) (s:=1) (by decide +kernel)
theorem rows650 : Fast.Chunk cfg 650 2 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102
