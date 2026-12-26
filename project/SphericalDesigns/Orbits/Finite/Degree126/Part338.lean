import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1014 : Fast.Chunk cfg 1014 1 :=
  Fast.Band.valid (r:=12) (k:=19) (s:=1) (by decide +kernel)
theorem rows1015 : Fast.Chunk cfg 1015 1 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=1) (by decide +kernel)
theorem rows1016 : Fast.Chunk cfg 1016 1 :=
  Fast.Band.valid (r:=12) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126
