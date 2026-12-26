import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows701 : Fast.Chunk cfg 701 2 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=1) (by decide +kernel)
theorem rows703 : Fast.Chunk cfg 703 2 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=1) (by decide +kernel)
theorem rows705 : Fast.Chunk cfg 705 2 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
