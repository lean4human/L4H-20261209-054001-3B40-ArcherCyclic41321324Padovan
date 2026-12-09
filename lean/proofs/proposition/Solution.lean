-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.ArcherCyclicPadovan

open D5.S3.Combinatorics

private theorem contains_iff (pattern word : List ℕ) :
    ArcherPadovan.contains pattern word ↔ ArrowWilfDefs.Contains pattern [] pattern.length word := by
  simp [ArcherPadovan.contains, ArrowWilfDefs.Contains]

private theorem claim_iff : wishpool_target_prop ↔ ArcherCyclicDefs.padovanClaim := by
  have cycleWord_eq (p : List ℕ) : ArcherPadovan.cycleWord p = ArcherCyclicDefs.orbitWord p := rfl
  have avoiders_eq (n : ℕ) :
      ArcherPadovan.avoiders n = ArcherCyclicDefs.cyclicAvoiders n [4, 1, 3, 2] [1, 3, 2, 4] := by
    simp only [ArcherPadovan.avoiders, ArcherCyclicDefs.cyclicAvoiders, ArcherCyclicDefs.IsCyclic,
      contains_iff, cycleWord_eq]
  let rec padovan_eq (j : ℕ) : ArcherPadovan.padovan j = ArcherCyclicDefs.padovan j :=
    match j with
    | 0 | 1 | 2 => rfl
    | k + 3 => by
      simp only [ArcherPadovan.padovan, ArcherCyclicDefs.padovan, padovan_eq (k + 1), padovan_eq k]
  simp only [wishpool_target_prop, ArcherCyclicDefs.padovanClaim, avoiders_eq, padovan_eq]

theorem wishpool_solution : wishpool_target_prop :=
  claim_iff.mpr ArcherCyclicPadovan.result
