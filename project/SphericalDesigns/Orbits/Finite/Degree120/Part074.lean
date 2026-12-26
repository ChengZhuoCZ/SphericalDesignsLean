import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows441 : Fast.Chunk cfg 441 2 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=1) (by decide +kernel)
theorem rows443 : Fast.Chunk cfg 443 2 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)
theorem rows445 : Fast.Chunk cfg 445 2 :=
  Fast.Band.valid (r:=4) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120
