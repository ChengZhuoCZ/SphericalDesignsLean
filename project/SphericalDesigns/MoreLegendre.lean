import SphericalDesigns.IsolatedLatitudes
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 2000000
lemma raw6 (x:ℝ):rawWave 0 6 x=(231*x^6 - 315*x^4 + 105*x^2 - 5)/16 :=by
  have h:=raw_bonnet 0 4 x;norm_num [raw4,raw5] at h;linear_combination h/6
lemma raw7 (x:ℝ):rawWave 0 7 x=(429*x^7 - 693*x^5 + 315*x^3 - 35*x)/16 :=by
  have h:=raw_bonnet 0 5 x;norm_num [raw5,raw6] at h;linear_combination h/7
lemma raw8 (x:ℝ):rawWave 0 8 x=(6435*x^8 - 12012*x^6 + 6930*x^4 - 1260*x^2 + 35)/128 :=by
  have h:=raw_bonnet 0 6 x;norm_num [raw6,raw7] at h;linear_combination h/8
lemma raw9 (x:ℝ):rawWave 0 9 x=(12155*x^9 - 25740*x^7 + 18018*x^5 - 4620*x^3 + 315*x)/128 :=by
  have h:=raw_bonnet 0 7 x;norm_num [raw7,raw8] at h;linear_combination h/9
end
end SphericalDesigns.Polar
