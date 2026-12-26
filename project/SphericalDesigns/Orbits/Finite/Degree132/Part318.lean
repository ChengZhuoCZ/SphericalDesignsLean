import SphericalDesigns.Orbits.Finite.Degree132.Inputs

namespace SphericalDesigns.Orbits.Degree132
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows954 : Fast.Chunk cfg 954 1 :=
  Fast.Band.valid (r:=9) (k:=46) (s:=1) (by decide +kernel)
theorem rows955 : Fast.Chunk cfg 955 1 :=
  Fast.Band.valid (r:=9) (k:=47) (s:=1) (by decide +kernel)
theorem rows956 : Fast.Chunk cfg 956 1 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree132
