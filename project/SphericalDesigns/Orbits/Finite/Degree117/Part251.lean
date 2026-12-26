import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows753 : Fast.Chunk cfg 753 1 :=
  Fast.Band.valid (r:=17) (k:=46) (s:=2) (by decide +kernel)
theorem rows754 : Fast.Chunk cfg 754 1 :=
  Fast.Band.valid (r:=17) (k:=48) (s:=2) (by decide +kernel)
theorem rows755 : Fast.Chunk cfg 755 1 :=
  Fast.Band.valid (r:=18) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117
