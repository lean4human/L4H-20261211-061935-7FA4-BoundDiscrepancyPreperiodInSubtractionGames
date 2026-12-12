import Mathlib

def wishpool_target_prop : Prop :=
  let prefer (antagonistic : Bool) (best candidate : Nat × Nat) : Nat × Nat :=
    if best.1 > candidate.1 then best
    else if best.1 < candidate.1 then candidate
    else if antagonistic then
      if best.2 ≤ candidate.2 then best else candidate
    else if candidate.2 ≤ best.2 then best else candidate
  let outcome (subtractions : List Nat) (antagonistic : Bool) (heap : Nat) : Nat × Nat :=
    let scores : List (Nat × Nat) := Nat.rec ([] : List (Nat × Nat))
      (fun h history =>
        let best := subtractions.foldl (fun best s =>
          if 0 < s ∧ s ≤ h then
            let child := (history[h - s]?).getD (0, 0)
            prefer antagonistic best (child.2 + s, child.1)
          else best) (0, 0)
        history ++ [best])
      (heap + 1)
    (scores[heap]?).getD (0, 0)
  let discrepancy (subtractions : List Nat) (heap : Nat) : Int × Int :=
    let friendly := outcome subtractions false heap
    let antagonistic := outcome subtractions true heap
    ((antagonistic.1 : Int) - (friendly.1 : Int),
      (antagonistic.2 : Int) - (friendly.2 : Int))
  ∃ bound : Nat → Nat, ∀ (subtractions : List Nat) (maximum : Nat),
    subtractions.Nodup →
    maximum ∈ subtractions →
    (∀ s ∈ subtractions, 0 < s ∧ s ≤ maximum) →
    ∃ start period : Nat, start ≤ bound maximum ∧ 0 < period ∧
      ∀ heap : Nat, start ≤ heap →
        discrepancy subtractions (heap + period) = discrepancy subtractions heap
