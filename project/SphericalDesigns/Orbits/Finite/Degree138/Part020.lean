import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows60 : Fast.Chunk cfg 60 1 :=
  Fast.Band.valid (r:=0) (k:=61) (s:=1) (by decide +kernel)
theorem rows61 : Fast.Chunk cfg 61 1 :=
  Fast.Band.valid (r:=0) (k:=62) (s:=1) (by decide +kernel)
theorem rows62 : Fast.Chunk cfg 62 1 :=
  Fast.Band.valid (r:=0) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
