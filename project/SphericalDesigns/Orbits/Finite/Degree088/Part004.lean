import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows60 : Fast.Chunk cfg 60 5 :=
  Fast.Band.valid (r:=0) (k:=61) (s:=1) (by decide +kernel)
theorem rows65 : Fast.Chunk cfg 65 5 :=
  Fast.Band.valid (r:=0) (k:=66) (s:=1) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 5 :=
  Fast.Band.valid (r:=0) (k:=71) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088
