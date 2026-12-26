import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows577 : Fast.Chunk cfg 577 2 :=
  Fast.Band.valid (r:=6) (k:=56) (s:=1) (by decide +kernel)
theorem rows579 : Fast.Chunk cfg 579 1 :=
  Fast.Band.valid (r:=6) (k:=58) (s:=1) (by decide +kernel)
theorem rows580 : Fast.Chunk cfg 580 2 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106
