import Mathlib.Data.List.GetD
import Mathlib.Data.List.Range
import Mathlib.Data.List.Rotate
import Mathlib.Data.Set.Card
import Mathlib.Logic.Function.Iterate

/-- Replace each rank in the pattern by a value of that rank in a subsequence. -/
def ArcherPadovan.contains (pattern word : List ℕ) : Prop :=
  ∃ values : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < pattern.length → values i < values (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ pattern.length → values i ∈ word) ∧
    (pattern.map values).Sublist word

/-- Read the orbit of `1` for the length of the one-line permutation. -/
def ArcherPadovan.cycleWord (p : List ℕ) : List ℕ :=
  (List.range p.length).map fun i => (fun x => p.getD (x - 1) 0)^[i] 1

/-- Single cycles avoiding 4132 in one-line form and 1324 in every rotation. -/
def ArcherPadovan.avoiders (n : ℕ) : Set (List ℕ) :=
  {p | p.Perm (List.range' 1 n) ∧
    (ArcherPadovan.cycleWord p).Perm (List.range' 1 p.length) ∧
    ¬ ArcherPadovan.contains [4, 1, 3, 2] p ∧
    ∀ r < n, ¬ ArcherPadovan.contains [1, 3, 2, 4] ((ArcherPadovan.cycleWord p).rotate r)}

/-- The Padovan sequence in the zero-based indexing of OEIS A000931. -/
def ArcherPadovan.padovan : ℕ → ℕ
  | 0 => 1
  | 1 => 0
  | 2 => 0
  | k + 3 => ArcherPadovan.padovan (k + 1) + ArcherPadovan.padovan k

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → (ArcherPadovan.avoiders n).ncard = ArcherPadovan.padovan (3 * n)
