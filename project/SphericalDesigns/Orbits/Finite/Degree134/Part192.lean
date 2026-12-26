import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows576 : Fast.Chunk cfg 576 1 :=
  Fast.Band.valid (r:=4) (k:=85) (s:=1) (by decide +kernel)
theorem rows577 : Fast.Chunk cfg 577 1 :=
  Fast.Band.valid (r:=4) (k:=86) (s:=1) (by decide +kernel)
theorem rows578 : Fast.Chunk cfg 578 1 :=
  Fast.Band.valid (r:=4) (k:=87) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134
