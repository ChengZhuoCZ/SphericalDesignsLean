import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows108 : Fast.Chunk cfg 108 1 :=
  Fast.Band.valid (r:=1) (k:=76) (s:=2) (by decide +kernel)
theorem rows109 : Fast.Chunk cfg 109 1 :=
  Fast.Band.valid (r:=1) (k:=78) (s:=2) (by decide +kernel)
theorem rows110 : Fast.Chunk cfg 110 1 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
