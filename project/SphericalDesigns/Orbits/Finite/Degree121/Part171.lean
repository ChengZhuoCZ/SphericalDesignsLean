import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows513 : Fast.Chunk cfg 513 1 :=
  Fast.Band.valid (r:=9) (k:=74) (s:=2) (by decide +kernel)
theorem rows514 : Fast.Chunk cfg 514 1 :=
  Fast.Band.valid (r:=9) (k:=76) (s:=2) (by decide +kernel)
theorem rows515 : Fast.Chunk cfg 515 1 :=
  Fast.Band.valid (r:=9) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
