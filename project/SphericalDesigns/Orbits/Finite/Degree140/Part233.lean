import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows699 : Fast.Chunk cfg 699 1 :=
  Fast.Band.valid (r:=6) (k:=4) (s:=1) (by decide +kernel)
theorem rows700 : Fast.Chunk cfg 700 1 :=
  Fast.Band.valid (r:=6) (k:=5) (s:=1) (by decide +kernel)
theorem rows701 : Fast.Chunk cfg 701 1 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
