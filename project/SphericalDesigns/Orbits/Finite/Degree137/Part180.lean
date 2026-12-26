import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows540 : Fast.Chunk cfg 540 1 :=
  Fast.Band.valid (r:=9) (k:=56) (s:=2) (by decide +kernel)
theorem rows541 : Fast.Chunk cfg 541 1 :=
  Fast.Band.valid (r:=9) (k:=58) (s:=2) (by decide +kernel)
theorem rows542 : Fast.Chunk cfg 542 1 :=
  Fast.Band.valid (r:=9) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137
