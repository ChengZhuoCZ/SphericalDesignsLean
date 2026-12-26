import Lean.Environment
import Lean.Util.Path

/-!
Inspect every local module imported by the default target. Lean.Environment.replay
omits unsafe and partial implementations. In this project they are expected to
be compiler-generated companions of ordinary, checked recursive definitions.
Print each such name only after checking its original in the same module.
-/
open Lean

def main : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := `SphericalDesigns}] {} (loadExts := false)
  for mod in env.header.moduleNames, data in env.header.moduleData do
    unless [`SphericalDesigns, `FixedPointTheorems, `SpinShell, `DenseReaders].contains mod.getRoot do
      continue
    for c in data.constants do
      if let .axiomInfo _ := c then throw <| .userError s!"project axiom: {c.name}"
      if c.isUnsafe || c.isPartial then
        let .str n "_unsafe_rec" := c.name
          | throw <| .userError s!"unexpected implementation: {mod} {c.name}"
        let some orig := data.constants.find? (·.name == n)
          | throw <| .userError s!"missing original: {mod} {c.name}"
        unless !c.isUnsafe && c.isPartial && !orig.isUnsafe && !orig.isPartial do
          throw <| .userError s!"unexpected flags: {mod} {c.name}"
        let .defnInfo _ := orig
          | throw <| .userError s!"unexpected original kind: {mod} {c.name}"
        IO.println s!"{mod} {c.name}"
