import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1416 : Fast.Chunk cfg 1416 1 :=
  Fast.Band.valid (r:=17) (k:=6) (s:=1) (by decide +kernel)
theorem rows1417 : Fast.Chunk cfg 1417 1 :=
  Fast.Band.valid (r:=17) (k:=7) (s:=1) (by decide +kernel)
theorem rows1418 : Fast.Chunk cfg 1418 1 :=
  Fast.Band.valid (r:=17) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
