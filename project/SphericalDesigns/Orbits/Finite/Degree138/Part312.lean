import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows936 : Fast.Chunk cfg 936 1 :=
  Fast.Band.valid (r:=9) (k:=46) (s:=1) (by decide +kernel)
theorem rows937 : Fast.Chunk cfg 937 1 :=
  Fast.Band.valid (r:=9) (k:=47) (s:=1) (by decide +kernel)
theorem rows938 : Fast.Chunk cfg 938 1 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
