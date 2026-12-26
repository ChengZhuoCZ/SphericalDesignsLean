import SphericalDesigns.Bridge.Equation

/-! Exact compact convex domain of p. 13. Entries are local to their
nearest pole. The ordered arrays in the physical map are global. -/
namespace SphericalDesigns.Construction.Bridge
open Real Counts SphericalDesigns.Mask.Tail Arc
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 10000
variable {L n : ℕ} {i : Fin 26}

def low (n : ℕ) (i : Fin 26) : Field n := fun b j =>
  let c := sourceBox i (levelN n j)
  ((if b then c.xl else c.yl : ℤ):ℝ)/10^6
def up (n : ℕ) (i : Fin 26) : Field n := fun b j =>
  let c := sourceBox i (levelN n j)
  ((if b then c.xu else c.yu : ℤ):ℝ)/10^6
def box (n : ℕ) (i : Fin 26) : Set (Field n) := Set.Icc (low n i) (up n i)

lemma box_iff (v : Field n) : v ∈ box n i ↔
    ∀ j : Fin n, (sourceBox i (levelN n j)).represented (v true j) (v false j) := by
  simp only [box,Set.mem_Icc,Pi.le_def,Bool.forall_bool,low,up,if_true,Bool.false_eq_true,
    if_false,div_le_iff₀ (show 0 < (10:ℝ)^6 by positivity),le_div_iff₀ (show 0 < (10:ℝ)^6 by positivity),
    mul_comm _ ((10:ℝ)^6),Transition.Geom.Raw.represented]
  constructor
  · rintro ⟨⟨a,b⟩,c,d⟩ j
    exact ⟨b j,d j,a j,c j⟩
  · intro h
    exact ⟨⟨fun j => (h j).2.2.1,fun j => (h j).1⟩,fun j => (h j).2.2.2,fun j => (h j).2.1⟩

lemma box_nonempty (hi : i.val < 25) (n : ℕ) : (box n i).Nonempty := by
  obtain ⟨x,y,h⟩ := uniform_nonempty hi n
  refine ⟨fun b j => if b then orientedX n j (x j) else y j,(box_iff _).mpr ?_⟩
  exact fun j => h j j.isLt

lemma box_compact (n : ℕ) (i : Fin 26) : IsCompact (box n i) := isCompact_Icc
lemma box_convex (n : ℕ) (i : Fin 26) : Convex ℝ (box n i) := convex_Icc _ _

def X (v : Field n) (j : ℕ) : ℝ := if h : j < n then orientedX n j (v true ⟨j,h⟩) else 0
def Y (v : Field n) (j : ℕ) : ℝ := if h : j < n then v false ⟨j,h⟩ else 0
def report (n : ℕ) : Field n →ₗ[ℝ] Field n where
  toFun v := fun b j => if b then orientedX n j (v b j) else if levelN n j = 0 then 0 else v b j
  map_add' _ _ := by ext b j;simp only [Pi.add_apply,orientedX];split_ifs <;> ring
  map_smul' _ _ := by ext b j;simp only [Pi.smul_apply,orientedX,RingHom.id_apply,smul_eq_mul];split_ifs <;> ring

lemma extract (v : Field n) (j : Fin n) :
    X v j = orientedX n j (v true j) ∧ Y v j = v false j := by simp [X,Y,j.isLt]

lemma extract_box {v : Field n} (h : v ∈ box n i) : UniformCells i n (X v) (Y v) := by
  intro j hj
  simp only [X,Y,dif_pos hj,orient_twice]
  exact (box_iff _).mp h ⟨j,hj⟩

lemma coord_X : Motion.Coordinates n (X (n:=n)) := by
  intro j
  simp_rw [(extract _ j).1]
  unfold orientedX
  split <;> fun_prop

lemma coord_Y : Motion.Coordinates n (Y (n:=n)) := by
  intro j
  simp_rw [(extract _ j).2]
  fun_prop

lemma trial_cont (L : ℕ) (i : Fin 26) :
    Continuous fun v : Field n => trial L n i (X v) (Y v) := by
  refine continuous_pi (fun b => continuous_pi (fun j => ?_))
  have x := coord_X j
  have y := coord_Y j
  simp only [trial,actualY,targetY,varianceInput,z]
  split_ifs <;> fun_prop

lemma trial_fixed (g : Counts.Grid L n i) {r v : Field n} (fix : report n r = v)
    (pole : ∀ j : Fin n, levelN n j = 0 → r false j = actualY L n i (X v) (Y v) j) :
    trial L n i (X v) (Y v) = r := by
  ext b j
  have hv := congrFun (congrFun fix b) j
  simp only [report,LinearMap.coe_mk,AddHom.coe_mk] at hv
  cases b
  · by_cases e : levelN n j = 0
    · exact (pole j e).symm
    · simp only [trial,Bool.false_eq_true,if_false,actualY_eq g j.isLt,if_neg e,(extract v j).2]
      simpa only [Bool.false_eq_true,if_false,if_neg e] using hv.symm
  · simp only [if_true] at hv
    simp only [trial,if_true,(extract v j).1,←hv,orient_twice]

end
end SphericalDesigns.Construction.Bridge
