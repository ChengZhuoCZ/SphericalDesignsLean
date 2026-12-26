import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows48 : Fast.Chunk cfg 48 2 :=
  Fast.Band.valid (r:=0) (k:=98) (s:=2) (by decide +kernel)
theorem rows50 : Fast.Chunk cfg 50 2 :=
  Fast.Band.valid (r:=0) (k:=102) (s:=2) (by decide +kernel)
theorem rows52 : Fast.Chunk cfg 52 2 :=
  Fast.Band.valid (r:=0) (k:=106) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
