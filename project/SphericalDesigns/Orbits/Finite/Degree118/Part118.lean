import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows701 : Fast.Chunk cfg 701 2 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=1) (by decide +kernel)
theorem rows703 : Fast.Chunk cfg 703 2 :=
  Fast.Band.valid (r:=8) (k:=32) (s:=1) (by decide +kernel)
theorem rows705 : Fast.Chunk cfg 705 2 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118
