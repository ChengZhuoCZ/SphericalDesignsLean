import SphericalDesigns.Direct954.ExteriorAll
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Complex Real Finset
noncomputable section
set_option maxHeartbeats 2500000
set_option maxRecDepth 32768
def wordmass(r c:Bool):ℤ:=∑k∈retained 125,|center (k+125).toNat r c|
theorem mass_number:∀r:Bool,1000*(wordmass r true+wordmass r false)≤6341*2^48:=by decide +kernel
def coreMass(r c:Bool):ℝ:=∑k∈retained 125,‖core r c k‖
lemma coreMass_eq(r c:Bool):coreMass r c=(wordmass r c:ℝ)/2^48:=by
 unfold wordmass coreMass core
 push_cast;simp only[norm_div,norm_pow,Complex.norm_two,Complex.norm_intCast];rw[sum_div]
theorem both_mass(r:Bool):coreMass r true+coreMass r false≤6341/1000:=by
 rw[coreMass_eq,coreMass_eq,←add_div]
 have h:=mass_number r
 have z:(1000:ℝ)*((wordmass r true:ℝ)+(wordmass r false:ℝ))≤6341*2^48:=by exact_mod_cast h
 linarith
def action(r c:Bool)(x:ℤ→ℂ):ℂ:=∑'k:ℤ,genuine r c k*x k
def finiteAct(r c:Bool)(x:ℤ→ℂ):ℂ:=∑k∈retained 125,core r c k*x k
lemma action_source(r c:Bool){x y:ℤ→ℂ}{B E:ℝ}(hx:∀k,‖x k‖≤B)
 (err:∀k∈retained 125,‖x k-y k‖≤E):
 ‖action r c x-finiteAct r c y‖≤(21/100000000)*B+coreMass r c*E:=by
 have tri:=dist_triangle (action r c x) (finiteAct r c x) (finiteAct r c y);rw[dist_eq_norm,dist_eq_norm,dist_eq_norm] at tri
 apply tri.trans;apply add_le_add
 · exact all_frequencies _ _ x hx
 · unfold finiteAct coreMass;rw[←sum_sub_distrib,sum_mul]
   apply (norm_sum_le ..).trans;apply sum_le_sum;intro k hk
   rw[←mul_sub,norm_mul];exact mul_le_mul_of_nonneg_left (err k hk) (norm_nonneg _)
theorem projected_source (r:Bool){x y:Bool→ℤ→ℂ}{B E:ℝ}(hx:∀c k,‖x c k‖≤B)
 (err:∀ c k,k∈retained 125→‖x c k-y c k‖≤E)(pos:0≤E):
 ‖(action r true (x true)+action r false (x false))-
   (finiteAct r true (y true)+finiteAct r false (y false))‖≤(42/100000000)*B+6341/1000*E:=by
 rw[add_sub_add_comm];apply (norm_add_le ..).trans
 apply (add_le_add (action_source _ _ (hx true) (err true)) (action_source _ _ (hx false) (err false))).trans
 have b:=mul_le_mul_of_nonneg_right (both_mass r) pos
 linarith only[b]
#print axioms projected_source
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
