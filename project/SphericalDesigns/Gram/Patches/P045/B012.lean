import SphericalDesigns.Gram.Patches.P045.Inputs

namespace SphericalDesigns.Construction.Gram.P045.B012
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  -Int.ofNat (wideNat% "AA232H1JiUzwMBY1jIXz//////////////////////////////////////////////////////////////////////////////////////////////////////////u0Nj7MMyPUQDlLgTidzTwE/////////////////////////////////////////////////////////////////////////////////////////////////////////9gEOg9ny0HbglL9dH3PPPRw/////////////////////////////////////////////////////////////////////////////////////////////////////////tYhZ4BJCEfykOG0MAkivtOr////////////////////////////////////////////////////////////////////////////////////////////////////////92eUUcBNSQDNwLNYBuw1lUyo////////////////////////////////////////////////////////////////////////////////////////////////////////wU5USfT+P4XImz5v/zTtTmRI///////////////////////////////////////////////////////////////////////////////////////////////////////+PGF/GAgahcbrI3PzSMjaZS5F"),
  -Int.ofNat (wideNat% "AAANQWPSJuWCF6mOjmLYl4Xi//////////////////////////////////////////////////////////////////////////////////////////////////////////pEIUOofCMkv18gM7YEptfs/////////////////////////////////////////////////////////////////////////////////////////////////////////9dbb+UDW7UvkAARGZrfKqKc/////////////////////////////////////////////////////////////////////////////////////////////////////////tIHwlzo/TSewUj778Hx2pwq////////////////////////////////////////////////////////////////////////////////////////////////////////91KmzjV47Wm6tuzlI2u2OcaT////////////////////////////////////////////////////////////////////////////////////////////////////////wRq3yPoZJrJeVrN4/bUghQE7"),
  -Int.ofNat (wideNat% "AAIL8AQMwQv++GQRYdnA//////////////////////////////////////////////////////////////////////////////////////////////////////////9nWflM7PKHY731VQHHXTl3//////////////////////////////////////////////////////////////////////////////////////////////////////////pzbW22/GUF0/1XUK9vAaIz/////////////////////////////////////////////////////////////////////////////////////////////////////////9apbuL9VVLqkMMha55No6Ad/////////////////////////////////////////////////////////////////////////////////////////////////////////s6ZUbIorIB46wLNgLkguGdZ////////////////////////////////////////////////////////////////////////////////////////////////////////90wzqEhIUhN4i58/9Utonfbc"),
  -Int.ofNat (wideNat% "AAAB3r0EgkqZ8mO42wLacg+i//////////////////////////////////////////////////////////////////////////////////////////////////////////81aoO0tPfYkD7Fq7NcQ7hC//////////////////////////////////////////////////////////////////////////////////////////////////////////pk9ylP9IokK0AoWSCSpMQI/////////////////////////////////////////////////////////////////////////////////////////////////////////9ZZS/rQpgUMxznG5M8GLome/////////////////////////////////////////////////////////////////////////////////////////////////////////s2SZSLL5Pl3Hy5bn7eSvJAq"),
  -Int.ofNat (wideNat% "AABNJ4Hz98MH+GcXhwRa///////////////////////////////////////////////////////////////////////////////////////////////////////////rEzqEX+VMWMcz8qFGb6k3//////////////////////////////////////////////////////////////////////////////////////////////////////////89Sgblwdk9hRzhoraYaEQR//////////////////////////////////////////////////////////////////////////////////////////////////////////pVj3qGCaxxa+aMkj0EtI44/////////////////////////////////////////////////////////////////////////////////////////////////////////9YjVPHqsb7CNXKC1G6A+pJ/"),
  -Int.ofNat (wideNat% "QqQ4bjen8leMOGQ1sRSM///////////////////////////////////////////////////////////////////////////////////////////////////////////kcyEKTM+oFDgF6nhUlz+K//////////////////////////////////////////////////////////////////////////////////////////////////////////88+p2QiZ6zSkV7s3NAkzwQ//////////////////////////////////////////////////////////////////////////////////////////////////////////pW2PDwzPnRBnxLoPDBbSmx"),
  -Int.ofNat (wideNat% "AAALNZ+DytVwBJIoKLB1///////////////////////////////////////////////////////////////////////////////////////////////////////////9KwSyA0yLLVEutJv8hiJ3///////////////////////////////////////////////////////////////////////////////////////////////////////////lpfX3ORAJYkIOsPPlPlvE//////////////////////////////////////////////////////////////////////////////////////////////////////////87tTOJxepdt0jxg00w1t35"),
  -Int.ofNat (wideNat% "CRvUxhgbpNcvgdCnlfVN///////////////////////////////////////////////////////////////////////////////////////////////////////////8SpF0tD3CZDWQnLBYgmC0///////////////////////////////////////////////////////////////////////////////////////////////////////////lwXxmND0RcKch8ixAYeRM"),
  -Int.ofNat (wideNat% "AAABl+E/cV1MMkAztMna////////////////////////////////////////////////////////////////////////////////////////////////////////////nq+EH9DoBkpvrw/pJKjG///////////////////////////////////////////////////////////////////////////////////////////////////////////8dmU/nTGmbbknTc5Ya1Bg"),
  -Int.ofNat (wideNat% "ATCXgmx/8+FgN33BCaZi////////////////////////////////////////////////////////////////////////////////////////////////////////////enTduROXIY3VpvBkF9G8"),
  -Int.ofNat (wideNat% "NO92nVIwoWCDKDb7////////////////////////////////////////////////////////////////////////////////////////////////////////////9aD9alxyRIPDRlb1HvIc"),
  -Int.ofNat (wideNat% "ACTugrXhEVyu12yRDUCa"),
  -Int.ofNat (wideNat% "B3/IafFocamO6T+p")]
noncomputable def vals1 : Array ℤ := #[
  -Int.ofNat (wideNat% "AAA0B8tbi5RrgcRMeBrS///////////////////////////////////////////////////////////////////////////////////////////////////////////9KpghGpyhbKmpTvYhykkH///////////////////////////////////////////////////////////////////////////////////////////////////////////sCpX84wBURXznUXO4ytAJ//////////////////////////////////////////////////////////////////////////////////////////////////////////9oyNIiyhIeZ92acUSCacGG"),
  Int.ofNat (wideNat% "WRU+jh1tGcC7sm3pDxo8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACv+YqM/ELYdlLdYlgCMjMAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAUStwpXYxK5vu/c6UNB8Aa"),
  -Int.ofNat (wideNat% "AAAHm2FZO2SDfrpYloVU////////////////////////////////////////////////////////////////////////////////////////////////////////////oC2ty5Ifi5tKiNWRgnjt///////////////////////////////////////////////////////////////////////////////////////////////////////////9Xd0eEfZs4JK3vU3EXjC1"),
  Int.ofNat (wideNat% "DAmxhHTbHFRak0PLublCAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAXyHsCgTzphHxiu8j7k2S"),
  -Int.ofNat (wideNat% "AAABFyHZvjzsg9Eq78IB////////////////////////////////////////////////////////////////////////////////////////////////////////////8nDLQSfPQg8bPotkpSbc"),
  Int.ofNat (wideNat% "AYRilqakGwud9F8Vx5WZ"),
  -Int.ofNat (wideNat% "J1Ma2kZRlxuCKxAl"),
  0,
  0,
  0,
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-432]?).getD 0

theorem f432 : getLine false 432 = Patch.fold 432 (patch.overlap 432) (data false) := by decide +kernel
theorem t432 : getLine true 432 = Patch.fold 432 (patch.overlap 432) (data true) := by decide +kernel
theorem line432 : patch.ready bank getLine 432 1 := Patch.one prepared f432 t432

theorem f433 : getLine false 433 = Patch.fold 433 (patch.overlap 433) (data false) := by decide +kernel
theorem t433 : getLine true 433 = Patch.fold 433 (patch.overlap 433) (data true) := by decide +kernel
theorem line433 : patch.ready bank getLine 433 1 := Patch.one prepared f433 t433

theorem f434 : getLine false 434 = Patch.fold 434 (patch.overlap 434) (data false) := by decide +kernel
theorem t434 : getLine true 434 = Patch.fold 434 (patch.overlap 434) (data true) := by decide +kernel
theorem line434 : patch.ready bank getLine 434 1 := Patch.one prepared f434 t434

theorem f435 : getLine false 435 = Patch.fold 435 (patch.overlap 435) (data false) := by decide +kernel
theorem t435 : getLine true 435 = Patch.fold 435 (patch.overlap 435) (data true) := by decide +kernel
theorem line435 : patch.ready bank getLine 435 1 := Patch.one prepared f435 t435

theorem f436 : getLine false 436 = Patch.fold 436 (patch.overlap 436) (data false) := by decide +kernel
theorem t436 : getLine true 436 = Patch.fold 436 (patch.overlap 436) (data true) := by decide +kernel
theorem line436 : patch.ready bank getLine 436 1 := Patch.one prepared f436 t436

theorem f437 : getLine false 437 = Patch.fold 437 (patch.overlap 437) (data false) := by decide +kernel
theorem t437 : getLine true 437 = Patch.fold 437 (patch.overlap 437) (data true) := by decide +kernel
theorem line437 : patch.ready bank getLine 437 1 := Patch.one prepared f437 t437

theorem f438 : getLine false 438 = Patch.fold 438 (patch.overlap 438) (data false) := by decide +kernel
theorem t438 : getLine true 438 = Patch.fold 438 (patch.overlap 438) (data true) := by decide +kernel
theorem line438 : patch.ready bank getLine 438 1 := Patch.one prepared f438 t438

theorem f439 : getLine false 439 = Patch.fold 439 (patch.overlap 439) (data false) := by decide +kernel
theorem t439 : getLine true 439 = Patch.fold 439 (patch.overlap 439) (data true) := by decide +kernel
theorem line439 : patch.ready bank getLine 439 1 := Patch.one prepared f439 t439

theorem f440 : getLine false 440 = Patch.fold 440 (patch.overlap 440) (data false) := by decide +kernel
theorem t440 : getLine true 440 = Patch.fold 440 (patch.overlap 440) (data true) := by decide +kernel
theorem line440 : patch.ready bank getLine 440 1 := Patch.one prepared f440 t440

theorem f441 : getLine false 441 = Patch.fold 441 (patch.overlap 441) (data false) := by decide +kernel
theorem t441 : getLine true 441 = Patch.fold 441 (patch.overlap 441) (data true) := by decide +kernel
theorem line441 : patch.ready bank getLine 441 1 := Patch.one prepared f441 t441

theorem f442 : getLine false 442 = Patch.fold 442 (patch.overlap 442) (data false) := by decide +kernel
theorem t442 : getLine true 442 = Patch.fold 442 (patch.overlap 442) (data true) := by decide +kernel
theorem line442 : patch.ready bank getLine 442 1 := Patch.one prepared f442 t442

theorem f443 : getLine false 443 = Patch.fold 443 (patch.overlap 443) (data false) := by decide +kernel
theorem t443 : getLine true 443 = Patch.fold 443 (patch.overlap 443) (data true) := by decide +kernel
theorem line443 : patch.ready bank getLine 443 1 := Patch.one prepared f443 t443

theorem f444 : getLine false 444 = Patch.fold 444 (patch.overlap 444) (data false) := by decide +kernel
theorem t444 : getLine true 444 = Patch.fold 444 (patch.overlap 444) (data true) := by decide +kernel
theorem line444 : patch.ready bank getLine 444 1 := Patch.one prepared f444 t444
theorem done : patch.ready bank getLine 432 13 :=
  (Patch.append (Patch.append (Patch.append line432 (Patch.append line433 line434)) (Patch.append line435 (Patch.append line436 line437))) (Patch.append (Patch.append line438 (Patch.append line439 line440)) (Patch.append (Patch.append line441 line442) (Patch.append line443 line444))))
end
end SphericalDesigns.Construction.Gram.P045.B012
