import SphericalDesigns.Interval.LastBlock313Entries
namespace SphereCert.Support.Seed313.Endpoint.LastBlock.F313
set_option maxRecDepth 80000
set_option maxHeartbeats 0
def os : Array ℕ := #[0,2,6,10,14,18,22,26,30,34,38,42,46,50,54,58,62,66,70,74,78,82,86,90,94,98,102,106,110,114,118,122,126,130,134,138,142,146,150,154,158,162,166,170,174,178,182,186,190,194,198,202,206,210,214,218,222,226,230,234,238,242,246,250,254,258,262,266,270,274,278,282,286,290,294,298,302,306,310,314,318,322,326,326,330,334,338,342,346,350,354,358,362,366,370,374,378,382,386,390,394,398,402,406,410,414,418,422,426,430,434,438,442,446,450,454,458,462,466,470,474,478,482,486,490,494,498,502,506,510,514,518,522,526,530,534,538,542,546,550,554,558,562,566,570,574,578,582,586,590,594,598,602,606,610,614,618,622,626,630,634,638,642,646,650,652]
def off (n:ℕ):ℕ:=os.getD n 0

def groupOK (i:ℕ) : Prop :=
  off i≤off (i+1) ∧
  bandRows i (raw.getD i default)=((List.range (off (i+1)-off i)).map fun j => tag (off i+j)) ∧
  (site (2*i)).angle=(raw.getD i default).angleLeft ∧
  (site (2*i+1)).angle=(if (raw.getD i default).r=0 then
      (raw.getD i default).angleLeft else (raw.getD i default).angleRight)
def rowOK (r:ℕ) : Prop :=
  (tag r).group<165 ∧ 0<(selectedCoeff (rawRow r) (tag r)).d ∧
  (selectedCoeff (rawRow r) (tag r)).n≠0 ∧
  sg.getD r 0=(if 0<(selectedCoeff (rawRow r) (tag r)).n then 1 else -1) ∧
  (weight r).valid B
def gc (b:ℕ) : Prop := ∀j:Fin 16,groupOK ((b*16+j.val)%165)
def rc (b:ℕ) : Prop := ∀j:Fin 64,rowOK ((b*64+j.val)%652)
instance (i:ℕ) : Decidable (groupOK i) := by unfold groupOK;infer_instance
instance (i:ℕ) : Decidable (rowOK i) := by unfold rowOK;infer_instance
instance (i:ℕ) : Decidable (gc i) := by unfold gc;infer_instance
instance (i:ℕ) : Decidable (rc i) := by unfold rc;infer_instance
end SphereCert.Support.Seed313.Endpoint.LastBlock.F313
