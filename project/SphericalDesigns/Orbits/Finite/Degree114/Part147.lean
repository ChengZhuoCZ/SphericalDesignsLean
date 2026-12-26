import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows870 : Fast.Chunk cfg 870 2 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=1) (by decide +kernel)
theorem rows872 : Fast.Chunk cfg 872 2 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=1) (by decide +kernel)
theorem rows874 : Fast.Chunk cfg 874 2 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
