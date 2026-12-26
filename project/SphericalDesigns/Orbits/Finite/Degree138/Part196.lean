import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows588 : Fast.Chunk cfg 588 1 :=
  Fast.Band.valid (r:=4) (k:=93) (s:=1) (by decide +kernel)
theorem rows589 : Fast.Chunk cfg 589 1 :=
  Fast.Band.valid (r:=4) (k:=94) (s:=1) (by decide +kernel)
theorem rows590 : Fast.Chunk cfg 590 1 :=
  Fast.Band.valid (r:=4) (k:=95) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
