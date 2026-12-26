import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows96 : Fast.Chunk cfg 96 1 :=
  Fast.Band.valid (r:=0) (k:=97) (s:=1) (by decide +kernel)
theorem rows97 : Fast.Chunk cfg 97 1 :=
  Fast.Band.valid (r:=0) (k:=98) (s:=1) (by decide +kernel)
theorem rows98 : Fast.Chunk cfg 98 1 :=
  Fast.Band.valid (r:=0) (k:=99) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130
