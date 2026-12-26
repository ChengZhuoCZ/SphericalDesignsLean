import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows513 : Fast.Chunk cfg 513 1 :=
  Fast.Band.valid (r:=3) (k:=97) (s:=1) (by decide +kernel)
theorem rows514 : Fast.Chunk cfg 514 1 :=
  Fast.Band.valid (r:=3) (k:=98) (s:=1) (by decide +kernel)
theorem rows515 : Fast.Chunk cfg 515 1 :=
  Fast.Band.valid (r:=3) (k:=99) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
