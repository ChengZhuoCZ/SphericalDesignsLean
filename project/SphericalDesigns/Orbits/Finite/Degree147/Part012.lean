import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows36 : Fast.Chunk cfg 36 1 :=
  Fast.Band.valid (r:=0) (k:=74) (s:=2) (by decide +kernel)
theorem rows37 : Fast.Chunk cfg 37 1 :=
  Fast.Band.valid (r:=0) (k:=76) (s:=2) (by decide +kernel)
theorem rows38 : Fast.Chunk cfg 38 1 :=
  Fast.Band.valid (r:=0) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147
