import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows60 : Fast.Chunk cfg 60 2 :=
  Fast.Band.valid (r:=1) (k:=16) (s:=2) (by decide +kernel)
theorem rows62 : Fast.Chunk cfg 62 2 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)
theorem rows64 : Fast.Chunk cfg 64 2 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
